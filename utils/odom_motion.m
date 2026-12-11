% odometry motion model deterministic
% THE MODEL DOES NOT INCLUDE NOISE
% input: X (=[xx; yy; thth]), u (=[delta_r1 delta_t delta_r2])
% output: Xt

% can be generalized for the particle filter
% applied to a matrix of poses
% X \in \mathbb{R}^{3 \times K} (same Xp)
function Xp = odom_motion(X,u)
    xp = X(1,:) + u(2,:) .* cos(X(3,:)+u(1,:));
    yp = X(2,:) + u(2,:) .* sin(X(3,:)+u(1,:));
    thetap = wrap_angle(X(3,:) + u(1,:) + u(3,:));
    Xp = [xp; yp; thetap];
end