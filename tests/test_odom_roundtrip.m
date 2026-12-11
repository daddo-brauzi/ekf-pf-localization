%% Test for the odometry (direct and inverse path)
% Given a pose, perform odometry commands and then
% compute the inverse
clear; close; clc

% Perform a suff high number of tests
% number of tests
N = 1000;
% errors
err = zeros(3,N);
for i = 1:N
    % random initial configuration
    X = [rand rand rand*4*pi-2*pi]';
    % random odometry command
    u = [rand*4*pi-2*pi rand*5 rand*4*pi-2*pi]';
    % compute direct model
    Xp = odom_motion(X,u);
    % compute the commands that generated and compare
    u_comp = pose_to_odom(X,Xp);
    % compute the error and wrap angles
    delta_u = u - u_comp;
    delta_u(1) = wrap_angle(delta_u(1));
    delta_u(3) = wrap_angle(delta_u(3));
    
    err(:,i) = delta_u;
end

fprintf("Maximal error for the roundtrip odometry \n")
disp(max(vecnorm(err,2)))