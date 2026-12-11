%% Script showing banana graphics for odometry corr
close; clear; clc

% initialize parameters
p = config();
% fix initial pose
X0 = p.x0;
% take an odometry nominal command
u_nom = [pi/3 2 pi/6]';
% simulate commands for std noise model
U = sample_odom_noise(u_nom,p.alpha,1000);
% evolve according to U
X = odom_motion(X0,U);
X_nom = odom_motion(X0,u_nom);

% representation
figure()
plot(X0(1),X0(2), "or", DisplayName="$\xi_0$")
hold on
scatter(X(1,:),X(2,:), "ob", DisplayName="$\xi_f$ noise")
plot(X_nom(1),X_nom(2), "om", DisplayName="$\xi_f$ nom")
legend(Interpreter="latex")
grid on

title("Banana shape odometry motion")