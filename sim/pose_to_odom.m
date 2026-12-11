% function to compute inverse odometry model
% input: X, Xp (X -> Xp) as robot configs
% input format [x y theta]
% output: delta = [delta_r1 delta_t delta_r2]'

function u = pose_to_odom(X,Xp)
    delta_r1 = atan2(Xp(2)-X(2),Xp(1)-X(1)) - X(3);
    delta_t = sqrt((Xp(1)-X(1))^2+(Xp(2)-X(2))^2);
    delta_r2 = Xp(3)-X(3)-delta_r1;
    % wrap the angles
    delta_r1 = wrap_angle(delta_r1);
    delta_r2 = wrap_angle(delta_r2);
    u = [delta_r1 delta_t delta_r2]';
end