% Standard Kalman filter on a 1/f noise signal (not white noise).
clear; clc; close all;

% Resolve paths relative to this script, not the user's working directory.
root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root, 'functions'), fullfile(root, 'third_party'));

rng(48);
fs = 100;
signal = powernoise(1, 50000, 'normalize');
output_dir = fullfile(root, 'results', 'runs', 'kalman_powernoise');
result = run_entropy_experiment(signal, fs, '1/f noise', 'standard', output_dir, 2);
