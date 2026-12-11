%% Test for the no-noise odometry trajectory
% The test goes like this:
% - generate trajectory with simulate_trajectory
% - take two consecutive poses and generate 
%   the real odometry
% - correct odometry with noise
% - simulate the next state
% Always compute the odometry on the real traj
% Apply commands to simulated one

clear; close; clc;
p = config();
X = simulate_trajectory(p);          % 3xK ground-truth poses [x; y; theta]
K = size(X,2);
% initialize simulated trajectory
X_hat = zeros(3,K);
X_hat(:,1) = X(:,1);

for k = 2:K
    % extract odometry
    uk = pose_to_odom(X(:,k-1),X(:,k));
    % correct odometry with 0 noise
    uk_correct = sample_odom_noise(uk,[0 0 0 0],1);
    % compute the estimated model
    X_hat(:,k) = odom_motion(X_hat(:,k-1),uk_correct);
end

% compute the error (wrap the angle)
err = X-X_hat;
err(3,:) = wrap_angle(err(3,:));

fprintf("Maximal position error for the dead_reckoning (alpha=0) \n")
disp(max(vecnorm(err(1:2,:))))
fprintf("Maximal angular error for the dead_reckoning (alpha=0) \n")
disp(max(err(3,:)))
