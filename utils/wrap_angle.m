% wrapping angles function
% input: a vector of angles (in radiants)
% output: the vector of wrapped angles in (-pi,pi]
function out = wrap_angle(a)
    out = pi - mod(pi - a, 2*pi);
end