% given a pose and odometry command returns
% a family of N sampled odometry commands
% with a given noise
% output format [3 N] matrix of odometry commands

function U_noisy = sample_odom_noise(u, alpha, N)
    d_r1 = u(1); d_r2 = u(3); d_t = u(2);
    d_r1_noisy = d_r1 + randn([1 N])*(alpha(1)*u(1)^2+alpha(2)*u(2)^2);
    d_r2_noisy = d_t + randn([1 N])*(alpha(3)*u(2)^2+alpha(4)*(u(1)^2+u(3)^2));
    d_r3_noisy = d_r2 + randn([1 N])*(alpha(1)*u(3)^2+alpha(2)*u(2)^2);
    U_noisy = [d_r1_noisy; d_r2_noisy; d_r3_noisy];
end