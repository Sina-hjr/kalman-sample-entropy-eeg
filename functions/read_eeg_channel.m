function [signal, fs, label] = read_eeg_channel(file, channel, expected_fs)
%READ_EEG_CHANNEL Read one EDF channel using MATLAB Signal Processing Toolbox.
%   The supplied channel index follows the original EDF file's channel order.
    if ~isfile(file)
        error('EDF file not found: %s. See README for dataset setup.', file);
    end
    info = edfinfo(file);
    validateattributes(channel, {'numeric'}, {'scalar','integer','>=',1,'<=',numel(info.SignalLabels)});
    label = string(info.SignalLabels(channel));
    fs = info.NumSamples(channel) / seconds(info.DataRecordDuration);
    if abs(fs - expected_fs) > 1e-9
        error('Unexpected sampling rate for %s: %g Hz (expected %g Hz).', label, fs, expected_fs);
    end
    tt = edfread(file, 'SelectedSignals', label);
    records = tt{:, 1};
    % EDF timetable cells hold one numeric vector per data record.
    if iscell(records)
        records = cellfun(@(x) x(:), records, 'UniformOutput', false);
        signal = vertcat(records{:});
    else
        signal = records(:);
    end
    signal = double(signal);
end
