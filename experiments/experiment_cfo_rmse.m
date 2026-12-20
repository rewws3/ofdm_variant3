function result = experiment_cfo_rmse(c,pre)
% EXPERIMENT_CFO_RMSE Отдельный численный эксперимент.
out = c.resultsDir;
% Для каждого Es/N0 используем ровно 300 независимых кадров.
% Идеальная компенсация использует точное значение CFO, поэтому
% остаточная ошибка определения частоты равна нулю.
rng(c.seedRMSE, 'twister');
m = numel(c.rmseSNRdB);
rmse = zeros(m, 1);
idealRMSE = rmse;
bias = rmse;
allEstimates = zeros(c.rmseFrames, m);

for i = 1:m
    N0 = c.Es/10^(c.rmseSNRdB(i)/10);
    for j = 1:c.rmseFrames
        [~, ~, data] = data_waveform(c, c.dataSymbols);
        tx = [pre; data];
        n = (0:numel(tx)-1).';
        clean = apply_cfo(tx,c.rmseEps,n,c.N);
        rx = channel(clean,c.hA,N0);
        allEstimates(j, i) = estimate_cfo(rx, c);
    end
    errorCFO = allEstimates(:, i) - c.rmseEps;
    rmse(i) = sqrt(mean(errorCFO.^2));
    bias(i) = mean(errorCFO);
    idealRMSE(i) = sqrt(mean((c.rmseEps - c.rmseEps).^2));
end

Trmse = table(c.rmseSNRdB(:), repmat(c.rmseFrames, m, 1), ...
    rmse, idealRMSE, bias, rmse*c.fs/c.N, ...
    'VariableNames', {'SNR_dB', 'frames', 'RMSE', 'RMSE_ideal', ...
    'bias', 'RMSE_Hz'});
fprintf('\nЗадание 4 варианта 3. Точность оценки CFO:\n');
disp(Trmse);
writetable(Trmse, fullfile(out, 'cfo_rmse.csv'));
writematrix(allEstimates, fullfile(out, 'cfo_estimates.csv'));

f = figure('Visible','off','Name', 'RMSE оценки CFO', 'Color', 'w');
plot(c.rmseSNRdB, rmse, 'o-', 'LineWidth', 1.6, 'MarkerSize', 6);
hold on;
plot(c.rmseSNRdB, idealRMSE, 'k--', 'LineWidth', 1.3);
grid on;
ylim([-0.035*max(rmse) max(rmse)*1.15]);
xlabel('E_s/N_0, дБ');
ylabel('RMSE(\epsilon)');
title('Оценка CFO: \epsilon = 0.2, 300 кадров на точку');
legend('Оценка по преамбуле', 'Идеальная компенсация', ...
    'Location', 'northeast');
save_plot(f,c,'cfo_rmse');

result.values = Trmse;
result.estimates = allEstimates;
end
