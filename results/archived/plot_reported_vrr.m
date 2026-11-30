% Plot archived VRR percentages verified against original output figures.
folder = fileparts(mfilename('fullpath'));
T = readtable(fullfile(folder, 'vrr_verified.csv'), 'TextType','string');
figure('Color','w');
tiledlayout(1,2,'TileSpacing','compact');
methods = {'MA','EWMA','KF','Modified KF'};
for dataset = ["Sleep", "Epilepsy"]
    nexttile;
    subset = T(T.Dataset == dataset,:);
    bar(subset{:,3:6}, 'grouped');
    xticks(1:height(subset));
    xticklabels(subset.Recording_or_channel);
    xtickangle(20);
    ylim([0 60]);
    ylabel('Variance reduction rate (%)');
    title(dataset + " EEG");
    legend(methods, 'Location','northwest');
    grid on;
end
sgtitle('Archived VRRs verified against original outputs');
