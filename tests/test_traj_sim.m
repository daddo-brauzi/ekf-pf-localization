%% test_traj_sim.m
% Animate the ground-truth unicycle trajectory and save it as a GIF.
clear; close all;

p = config();
X = simulate_trajectory(p);          % 3xK ground-truth poses [x; y; theta]
dt = 1/p.freq;                       % delta t
K = size(X, 2);

% --- Output settings ---------------------------------------------------
root = currentProject().RootFolder;  % requires the MATLAB project to be open
out_dir = fullfile(root, 'results');
if ~exist(out_dir, 'dir'), mkdir(out_dir); end
gif_file = fullfile(out_dir, 'trajectory_true.gif');

fps = 20;                            % GIF frame rate
step = max(1, round(1/(fps*dt)));    % use one simulation step every 'step'
robot_size = 0.3;                    % [m] size of the robot triangle

% --- Figure setup ------------------------------------------------------
fig = figure('Color', 'w', 'Position', [100 100 700 600]);
ax = axes(fig); hold(ax, 'on'); axis(ax, 'equal'); grid(ax, 'on'); box(ax, 'on');
xlabel(ax, 'x [m]'); ylabel(ax, 'y [m]');

margin = 1;
xlim(ax, [min(X(1,:)) - margin, max(X(1,:)) + margin]);
ylim(ax, [min(X(2,:)) - margin, max(X(2,:)) + margin]);

plot(ax, X(1,1), X(2,1), 'ko', 'MarkerFaceColor', 'g', 'MarkerSize', 9, ...
     'DisplayName', 'Start');
h_path  = plot(ax, NaN, NaN, '--', 'Color', [0 0.45 0.74], 'LineWidth', 1.2, ...
               'DisplayName', 'Trajectory');
h_robot = patch(ax, NaN, NaN, [0.85 0.33 0.10], 'EdgeColor', 'k', ...
                'DisplayName', 'Robot');
h_title = title(ax, '');
legend(ax, 'Location', 'northeastoutside');

% Robot shape in its own frame: a triangle pointing along the local x axis
tri = robot_size * [1.0  -0.6  -0.6;
                    0.0   0.5  -0.5];

% --- Animation loop ----------------------------------------------------
first_frame = true;
for k = 1:step:K
    th = X(3,k);
    R  = [cos(th) -sin(th); sin(th) cos(th)];
    P  = R * tri + X(1:2,k);         % rotate, then translate to the robot pose

    set(h_robot, 'XData', P(1,:), 'YData', P(2,:));
    set(h_path,  'XData', X(1,1:k), 'YData', X(2,1:k));
    set(h_title, 'String', sprintf('t = %.2f s', (k-1)*dt));
    drawnow;

    % Capture the frame and append it to the GIF
    [img, cmap] = rgb2ind(frame2im(getframe(fig)), 256);
    if first_frame
        imwrite(img, cmap, gif_file, 'gif', 'LoopCount', Inf, 'DelayTime', 1/fps);
        first_frame = false;
    else
        imwrite(img, cmap, gif_file, 'gif', 'WriteMode', 'append', 'DelayTime', 1/fps);
    end
end

fprintf('GIF saved to %s\n', gif_file);