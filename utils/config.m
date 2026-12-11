% function with project parameters
% output: params
function p = config()
    % time of the simulation [s]
    p.time = 20;
    % integration of the model [Hz]
    p.freq = 50;
    % translational velocity of motion [m/s]
    p.v = 1;
    % initial pose of the unicycle
    % \xi = [x y \theta]'
    p.x0 = [1 1 0]';
    % odometric noise (Thurn model)
    p.alpha = [4e-4 3e-4 4e-4 1e-4];
    % seed
    p.seed = 42;
end