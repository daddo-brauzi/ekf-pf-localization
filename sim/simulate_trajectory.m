% function to generate real poses of the robot
% with given commands
% input: struct with simulation parameters (i.e.
% output of config.m)
% output: pose of the robot in a matrix 3 x (K+1)
function X_true = simulate_trajectory(p)
    t = p.time;
    delta_t = 1/p.freq;
    % number of time steps
    K = t/delta_t;
    X0 = p.x0;
    X_true = zeros(3,K+1);
    X_true(:,1) = X0;
    % start the loop
    X_km = X0;
    % velocity for motion
    v_k = p.v;
    % angular velocity for pi/2 turn in 3 delta_t
    turn_step = 3;
    oo = pi/2 * (1/(turn_step*delta_t));
    % value for the rectangular motion
    forw_inst = floor((K-4*turn_step)/4);
    counter = 0;
    for k = 2:K+1
        % compute if the model needs to steer
        counter = counter + 1;
        if counter >= forw_inst
            % time to begin to turn
            omega_k = oo;
            if counter == forw_inst + 2
                % turn performed
                counter = 0;
            end
        else
            omega_k = 0;
        end
        % integrate the model using euler
        R_k = [cos(X_km(3)); sin(X_km(3))];
        X_k = X_km + [R_k*v_k; omega_k]*delta_t;
        X_true(:,k) = X_k;
        % update history
        X_km = X_k;
    end
end
