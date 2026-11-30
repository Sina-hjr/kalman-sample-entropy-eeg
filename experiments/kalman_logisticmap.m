% Standard Kalman filter on the logistic map.
clear; clc; close all;

% Resolve paths relative to this script, not the user's working directory.
root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root, 'functions'), fullfile(root, 'third_party'));

fs = 100;
r = 3.9;
x0 = 0.5;
n_transient = 1000;
n_samples = 50000;
x = zeros(1, n_transient + n_samples);
x(1) = x0;
for i = 2:numel(x)
    x(i) = r * x(i-1) * (1 - x(i-1));
end
signal = x(n_transient+1:end);
output_dir = fullfile(root, 'results', 'runs', 'kalman_logisticmap');
result = run_entropy_experiment(signal, fs, 'Logistic map (r=3.9)', 'standard', output_dir, 1);
