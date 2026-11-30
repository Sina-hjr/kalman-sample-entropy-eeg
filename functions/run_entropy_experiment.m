function result = run_entropy_experiment(signal, fs, label, mode, output_dir, plot_seconds)
%RUN_ENTROPY_EXPERIMENT Apply original filters, report VRR, and save outputs.
%   mode: 'standard', 'modified', or 'benchmark' (fixed KF, MA and EWMA).
    if nargin < 6
        plot_seconds = numel(signal) / fs;
    end
    [entropy, envar, t] = windowed_entropy(signal, fs);
    raw_variance = var(entropy);
    if ~isfinite(raw_variance) || raw_variance <= 0
        error('VRR requires a positive finite unfiltered entropy variance.');
    end
    Q = 0.1;
    R = 0.5;
    alpha = 0.1;
    switch mode
        case 'standard'
            names = {'Kalman filter'};
            estimates = {KalmanFilter(entropy, Q, R)};
        case 'modified'
            names = {'Modified Kalman filter'};
            estimates = {KalmanFilter_Modified(entropy, envar, alpha)};
        case 'benchmark'
            names = {'Kalman filter','Moving average','EWMA'};
            estimates = {KalmanFilter(entropy, Q, R), movmean(entropy, [4, 0]), EWMA(entropy, 0.5)};
        otherwise
            error('Unknown experiment mode: %s', mode);
    end
    variances = cellfun(@var, estimates);
    vrr = 100 * (raw_variance - variances) / raw_variance;
    result = table(names(:), repmat(raw_variance, numel(names), 1), variances(:), vrr(:), ...
        'VariableNames', {'Method','RawVariance','FilteredVariance','VRR_percent'});
    disp(result);

    figure('Color','w','Name',label);
    if strcmp(mode, 'benchmark')
        ax = axes;
    else
        tiledlayout(3, 1, 'TileSpacing','compact');
        nexttile;
        n = min(numel(signal), floor(plot_seconds * fs));
        plot((1:n)/fs, signal(1:n));
        ylabel('Amplitude'); xlabel('Time (s)'); title(label, 'Interpreter','none');
        nexttile;
        plot(t, envar, 'Color',[0.466 0.674 0.188]);
        xlabel('Time (s)'); ylabel('SampEn variance estimate');
        ax = nexttile;
    end
    plot(ax, t, entropy, 'Color',[0.5 0.5 0.5]); hold(ax, 'on');
    for k = 1:numel(estimates)
        plot(ax, t, estimates{k}, 'LineWidth',1.2);
    end
    xlabel(ax, 'Time (s)'); ylabel(ax, 'SampEn');
    legend(ax, [{'Original'}, names], 'Location','best');
    if strcmp(mode, 'benchmark')
        title(ax, label, 'Interpreter','none');
    else
        title(ax, sprintf('%s (VRR = %.2f%%)', names{1}, vrr(1)));
    end

    if ~isfolder(output_dir)
        mkdir(output_dir);
    end
    writetable(result, fullfile(output_dir, 'metrics.csv'));
    save(fullfile(output_dir, 'entropy_series.mat'), 'entropy','envar','t','estimates','names','Q','R','alpha','fs','label','mode');
    exportgraphics(gcf, fullfile(output_dir, 'entropy_comparison.png'), 'Resolution', 200);
end
