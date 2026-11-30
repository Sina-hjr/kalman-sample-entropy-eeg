function [signal, fs, label] = load_example_eeg(data_dir, dataset, selection)
%LOAD_EXAMPLE_EEG Recreate the recording/channel choices in the source scripts.
    switch dataset
        case 'epilepsy'
            file = fullfile(data_dir, 'chbmit', 'chb01', 'chb01_03.edf');
            [signal, fs, actual_label] = read_eeg_channel(file, selection, 256);
            label = sprintf('Epilepsy EEG (%s)', actual_label);
        case 'sleep'
            ids = {'SC4001E0','SC4011E0','SC4021E0','SC4032E0'};
            segments = [35400 35790; 21540 22200; 21870 22680; 27630 28180];
            idx = find(strcmp(ids, selection), 1);
            if isempty(idx)
                error('Unknown sleep recording: %s', selection);
            end
            file = fullfile(data_dir, 'sleep-edfx', 'sleep-cassette', [ids{idx}, '-PSG.edf']);
            [signal, fs, actual_label] = read_eeg_channel(file, 1, 100);
            first = segments(idx, 1) * fs + 1;
            last = segments(idx, 2) * fs;
            if last > numel(signal)
                error('Requested sleep segment exceeds the recording length.');
            end
            signal = signal(first:last);
            label = sprintf('Sleep EEG - %s (%s)', ids{idx}, actual_label);
        otherwise
            error('Unknown dataset: %s', dataset);
    end
end
