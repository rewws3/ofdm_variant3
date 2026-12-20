function result = experiment_cfo_noiseless(c,pre)
% EXPERIMENT_CFO_NOISELESS Отдельный численный эксперимент.
out = c.resultsDir;
% Кадр варианта: преамбула и 7 различных символов данных.
rng(c.seedRotation, 'twister');
[b, X, txData] = data_waveform(c, c.dataSymbols);
tx = [pre; txData];
n = (0:numel(tx)-1).';              % непрерывная нумерация внутри кадра

assert(numel(tx) == (c.dataSymbols+1)*c.symSamples);
assert(numel(b) == 728);

% Вносим CFO при epsilon = 0.2 и проверяем поворот созвездия
% по первому символу данных.
rx = apply_cfo(tx, 0.2, n, c.N);
[Xrot, ~] = ofdm_rx(rx(c.symSamples+1:end), ...
    c, c.dataSymbols, c.hA);
phiMeasured = angle(sum(conj(X(:,1)).*Xrot(:,1)))*180/pi;
firstUsefulCenter = c.symSamples + c.Ncp + (c.N-1)/2;
phiExpected = angle(exp(1j*2*pi*0.2*firstUsefulCenter/c.N))*180/pi;

fprintf('\nЗадание 1 варианта 3. Кадр: %d отсчётов, %d бит данных\n', ...
    numel(tx), numel(b));
fprintf('Без шума, epsilon=0.2: расчётный поворот %.3f°, измеренный %.3f°\n', ...
    phiExpected, phiMeasured);

Trot = table(phiExpected, phiMeasured, ...
    'VariableNames', {'expected_deg', 'measured_deg'});
writetable(Trot, fullfile(out, 'rotation_check.csv'));

% Для двух полезных половин преамбулы r1 и r2:
%   P = sum(conj(r1).*r2);
%   epsilon_hat = N*angle(P)/(2*pi*L).
% Проверяем оценку и компенсацию для всех шести значений CFO.
eHat0 = zeros(numel(c.eps), 1);
zeroBER = eHat0;
for i = 1:numel(c.eps)
    rx = apply_cfo(tx, c.eps(i), n, c.N);
    eHat0(i) = estimate_cfo(rx, c);
    corrected = apply_cfo(rx, -eHat0(i), n, c.N);
    [~, bh] = ofdm_rx(corrected(c.symSamples+1:end), ...
        c, c.dataSymbols, c.hA);
    zeroBER(i) = nnz(bh ~= b)/numel(b);
end
assert(max(abs(eHat0 - c.eps(:))) < 1e-12 && all(zeroBER == 0));

Tzero = table(c.eps(:), eHat0, abs(eHat0 - c.eps(:)), zeroBER, ...
    'VariableNames', {'epsilon', 'epsilon_hat', 'abs_error', 'BER_after'});
fprintf('\nЗадание 2 варианта 3. Оценка CFO без шума:\n');
disp(Tzero);
writetable(Tzero, fullfile(out, 'cfo_noiseless.csv'));

result.values = Tzero;
result.rotation = Trot;
end
