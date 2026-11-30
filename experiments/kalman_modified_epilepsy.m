% Modified sample-entropy filtering for epilepsy EEG.
clear; clc; close all;

% Resolve paths relative to this script, not the user's working directory.
root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root, 'functions'), fullfile(root, 'third_party'));

% Select a recording/channel: 5=FP1-F3, 6=F3-C3, 7=C3-P3, 8=P3-O1.
selection = 8;
data_dir = fullfile(root, 'data');
[signal, fs, label] = load_example_eeg(data_dir, 'epilepsy', selection);
output_dir = fullfile(root, 'results', 'runs', 'kalman_modified_epilepsy', string(selection));
result = run_entropy_experiment(signal, fs, label, 'modified', output_dir);
