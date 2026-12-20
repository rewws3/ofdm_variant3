function result = experiment_base(c)
% EXPERIMENT_BASE Отдельный численный эксперимент.
out = c.resultsDir;
% Для каждого Eb/N0 передаём не менее 100000 бит и сравниваем
% экспериментальную BER с теоретической кривой QPSK.
rng(c.seedBase, 'twister');
m = numel(c.EbN0dB);
baseErrors = zeros(m, 1);
baseBits = baseErrors;
for i = 1:m
    [b, ~, tx] = data_waveform(c, c.baseSymbols);
    % Eb — энергия на один полезный информационный бит активной
    % поднесущей: Es/2. Энергия циклического префикса в эту ось не входит.
    N0 = c.Eb / 10^(c.EbN0dB(i)/10);
    rx = channel(tx,c.hA,N0);
    [~, bh] = ofdm_rx(rx, c, c.baseSymbols, c.hA);
    baseErrors(i) = nnz(bh ~= b);
    baseBits(i) = numel(b);
end

baseBER = baseErrors./baseBits;
baseTheory = 0.5*erfc(sqrt(10.^(c.EbN0dB(:)/10)));

Tbase = table(c.EbN0dB(:), baseBits, baseErrors, baseBER, baseTheory, ...
    'VariableNames', {'EbN0_dB', 'bits', 'errors', 'BER', 'BER_theory'});
fprintf('\nЗадание 4. Базовый BER в канале A:\n');
disp(Tbase);
writetable(Tbase, fullfile(out, 'base_ber.csv'));

f = figure('Visible','off','Name', 'Базовый OFDM в канале с АБГШ', 'Color', 'w');
fine = linspace(0, 10, 201);
semilogy(fine, 0.5*erfc(sqrt(10.^(fine/10))), 'k-', 'LineWidth', 1.5);
hold on;
plot_ber(c.EbN0dB, baseBER, baseBits, 'o', [0 0.35 0.75], 'Модель OFDM');
grid on;
xlabel('E_b/N_0, дБ (на полезный бит)');
ylabel('Вероятность битовой ошибки (BER)');
title('Базовый OFDM: QPSK в канале A с АБГШ');
legend('Теория QPSK', 'Модель OFDM', 'Location', 'southwest');
if any(baseBER == 0)
    add_zero_note();
end
save_plot(f,c,'ber_ebn0');

result.values = Tbase;
end
