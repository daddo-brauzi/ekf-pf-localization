close all
clear
clc

% test the function wrap_angle.m
tol = 1e-12;

out = wrap_angle(3*pi);
assert(abs(out - pi) < tol, 'wrap_angle(3*pi) should get pi, obtained %g', out);
out = wrap_angle(-3*pi/2);
assert(abs(out - (pi/2)) < tol, 'wrap_angle(-3*pi/2) should get -pi/2, obtained %g', out);

disp('All tests passed');