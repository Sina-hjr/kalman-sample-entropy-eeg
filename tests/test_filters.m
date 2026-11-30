function test_filters
%TEST_FILTERS Smoke checks for deterministic filter behavior and SampEn.
    root = fileparts(fileparts(mfilename('fullpath')));
    addpath(fullfile(root, 'functions'), fullfile(root, 'third_party'));
    z = [1 3 2 5];
    assert(isequal(EWMA(z, 0.5), [1 2 2 3.5]));
    assert(max(abs(KalmanFilter(ones(1,4), 0.1, 0.5) - 1)) < 1e-12);
    assert(max(abs(KalmanFilter(z, 0.1, 0.5) - ...
        KalmanFilter_Modified(z, 0.5*ones(size(z)), 0.2))) < 1e-12);
    if exist('SampEnVar', 'file') ~= 2
        disp('Filter smoke checks passed; entropy check skipped (install SampEnVar.m).');
        return
    end
    [s, v] = SampEnVar(2, 0.1, [1 1 1 1 1 1], 1);
    assert(abs(s) < 1e-12 && abs(v) < 1e-12);
    disp('All filter smoke checks passed.');
end
