function result = experiment_cfo_ber(c,pre)
% EXPERIMENT_CFO_BER Отдельный численный эксперимент.
out = c.resultsDir;
% Для каждого epsilon передаём 300 независимых кадров по 7 символов
% данных. Три режима сравниваются на одних и тех же битах и шуме.
rng(c.seedBER, 'twister');
m = numel(c.eps);
errorsNo = zeros(m, 1);
errorsEst = errorsNo;
errorsIdeal = errorsNo;
bits = errorsNo;
N0 = c.Es/10^(c.berSNRdB/10);      % Es/N0 на активной поднесущей

for i = 1:m
    for j = 1:c.berFrames
        [b, ~, data] = data_waveform(c, c.dataSymbols);
        tx = [pre; data];
        n = (0:numel(tx)-1).';
        clean = apply_cfo(tx,c.eps(i),n,c.N);
        rx = channel(clean,c.hA,N0);
        eHat = estimate_cfo(rx, c);
        corrected = apply_cfo(rx, -eHat, n, c.N);
        ideal = apply_cfo(rx, -c.eps(i), n, c.N);

        % Одни и те же биты и шум для трёх приёмников.
        % Преамбула в BER не участвует.
        [~, b0] = ofdm_rx(rx(c.symSamples+1:end), ...
            c, c.dataSymbols, c.hA);
        [~, b1] = ofdm_rx(corrected(c.symSamples+1:end), ...
            c, c.dataSymbols, c.hA);
        [~, b2] = ofdm_rx(ideal(c.symSamples+1:end), ...
            c, c.dataSymbols, c.hA);

        e0=nnz(b0~=b); e1=nnz(b1~=b); e2=nnz(b2~=b);
        errorsNo(i)=errorsNo(i)+e0;
        errorsEst(i)=errorsEst(i)+e1;
        errorsIdeal(i)=errorsIdeal(i)+e2;
        bits(i) = bits(i) + numel(b);
    end
end
assert(all(bits == c.berFrames*c.bitsPerSymbol*c.dataSymbols));

Tber = table(c.eps(:), bits, errorsNo, errorsEst, errorsIdeal, ...
    errorsNo./bits, errorsEst./bits, errorsIdeal./bits, ...
    'VariableNames', {'epsilon', 'bits', 'errors_no', 'errors_est', ...
    'errors_ideal', 'BER_no', 'BER_est', 'BER_ideal'});
fprintf('\nЗадание 3 варианта 3. BER при Es/N0 = 12 дБ:\n');
disp(Tber);
writetable(Tber, fullfile(out, 'cfo_ber.csv'));

f = figure('Visible','off','Name', 'BER от CFO', 'Color', 'w');
plot_ber(c.eps, Tber.BER_no, bits, 'o', [0.75 0.20 0.12], ...
    'Без компенсации');
hold on;
plot_ber(c.eps, Tber.BER_est, bits, 's', [0 0.35 0.75], ...
    'Оценка по преамбуле');
plot_ber(c.eps, Tber.BER_ideal, bits, '^', [0.15 0.55 0.30], ...
    'Идеальная компенсация');
grid on;
ylim([min(1./bits)/2 1]);
xlabel('Нормированное частотное рассогласование \epsilon');
ylabel('Вероятность битовой ошибки (BER)');
title('Влияние CFO при E_s/N_0 = 12 дБ');
legend('Location', 'southwest');
if any(Tber.BER_no == 0 | Tber.BER_est == 0 | Tber.BER_ideal == 0)
    add_zero_note();
end
save_plot(f,c,'cfo_ber');

result.values = Tber;
end
