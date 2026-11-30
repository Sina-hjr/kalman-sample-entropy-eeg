function [entropy, envar, t] = windowed_entropy(signal, fs)
%WINDOWED_ENTROPY Compute SampEn and variance in complete five-second windows.
    if exist('SampEnVar', 'file') ~= 2
        error('windowed_entropy:MissingDependency', ...
            'Install upstream SampEnVar.m in third_party/ (see README.md).');
    end
    validateattributes(signal, {'numeric'}, {'vector','real','finite','nonempty'});
    validateattributes(fs, {'numeric'}, {'scalar','integer','positive'});
    window_seconds = 5;
    window_samples = fs * window_seconds;
    n_windows = floor(numel(signal) / window_samples);
    if n_windows < 2
        error('At least two complete five-second windows are required.');
    end

    entropy = zeros(1, n_windows);
    envar = zeros(1, n_windows);
    for j = 1:n_windows
        sig = signal((j-1)*window_samples+1:j*window_samples);
        r = 0.15 * std(sig);
        [entropy(j), envar(j)] = SampEnVar(2, r, sig, 1);
    end
    t = (1:n_windows) * window_seconds;  % Window-end times.
    if any(~isfinite(entropy)) || any(~isfinite(envar))
        error('Nonfinite entropy/variance: inspect windows for zero template matches.');
    end
end
