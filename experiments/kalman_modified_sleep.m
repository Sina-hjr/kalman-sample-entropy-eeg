% Modified sample-entropy filtering for sleep EEG.
clear; clc; close all;

% Resolve paths relative to this script, not the user's working directory.
root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root, 'functions'), fullfile(root, 'third_party'));

% Select a recording/channel: SC4001E0, SC4011E0, SC4021E0, or SC4032E0.
selection = 'SC4021E0';
data_dir = fullfile(root, 'data');
[signal, fs, label] = load_example_eeg(data_dir, 'sleep', selection);
output_dir = fullfile(root, 'results', 'runs', 'kalman_modified_sleep', string(selection));
result = run_entropy_experiment(signal, fs, label, 'modified', output_dir);
