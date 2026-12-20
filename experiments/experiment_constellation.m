function result = experiment_constellation(c,pre)
% EXPERIMENT_CONSTELLATION Отдельный численный эксперимент.
out = c.resultsDir;
% Отдельный независимый кадр при epsilon = 0.2 и Es/N0 = 12 дБ.
rng(c.seedConstellation, 'twister');
[~, X, data] = data_waveform(c, c.dataSymbols);
tx = [pre; data];
n = (0:numel(tx)-1).';
[rx,~] = channel(apply_cfo(tx,0.2,n,c.N),c.hA,c.Es/10^(12/10));
eHat = estimate_cfo(rx, c);
corrected = apply_cfo(rx, -eHat, n, c.N);
[Xno, ~] = ofdm_rx(rx(c.symSamples+1:end), ...
    c, c.dataSymbols, c.hA);
[Xest, ~] = ofdm_rx(corrected(c.symSamples+1:end), ...
    c, c.dataSymbols, c.hA);

Tconst = table(0.2, eHat, evm_percent(Xno, X), evm_percent(Xest, X), ...
    'VariableNames', {'epsilon', 'epsilon_hat', ...
    'EVM_no_percent', 'EVM_est_percent'});
fprintf('\nРезультат варианта 3. Созвездие:\n');
disp(Tconst);
writetable(Tconst, fullfile(out, 'constellation_metrics.csv'));

Tpoints = table(real(X(:,1)), imag(X(:,1)), ...
    real(Xno(:,1)), imag(Xno(:,1)), ...
    real(Xest(:,1)), imag(Xest(:,1)), ...
    'VariableNames', {'I_tx', 'Q_tx', 'I_no', 'Q_no', 'I_est', 'Q_est'});
writetable(Tpoints, fullfile(out, 'constellation_points.csv'));

f = figure('Visible','off','Name', 'Созвездие QPSK', 'Color', 'w', ...
    'Position', [100 100 900 440]);
ref = [-1-1j; -1+1j; 1-1j; 1+1j]/sqrt(2);
lim = 1.1*max([1.5; abs(real(Xno(:,1))); abs(imag(Xno(:,1))); ...
    abs(real(Xest(:,1))); abs(imag(Xest(:,1)))]);
subplot(1, 2, 1);
plot_constellation(Xno(:,1), ref, lim);
title('До компенсации');
subplot(1, 2, 2);
plot_constellation(Xest(:,1), ref, lim);
title(sprintf('После компенсации (оценка %.4f)', eHat));
sgtitle('Первый символ данных: \epsilon = 0.2, E_s/N_0 = 12 дБ');
save_plot(f,c,'constellation');

result.metrics = Tconst;
result.points = Tpoints;
result.X = X;
result.Xno = Xno;
result.Xest = Xest;
end
