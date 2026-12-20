function [pre,baseChecks] = run_checks(c)
% RUN_CHECKS Проверяет обязательные условия без шума и готовит преамбулу.
% Проверяются: CP покрывает задержку канала B, BER = 0 в каналах A и B,
% две половины преамбулы одинаковы.

assert(c.Ncp >= max(find(c.hB)-1), ...
    'CP не покрывает максимальную задержку канала B.');

rng(c.seedChecks,'twister');
S = 20;
b = rand(c.bitsPerSymbol,S) > 0.5;
[tx,X] = ofdm_tx(b,c);
BER = zeros(2,1);
EVM = BER;
for i = 1:2
    if i == 1
        h = c.hA;
    else
        h = c.hB;
    end
    rx = channel(tx,h,0);
    [xh,bh] = ofdm_rx(rx,c,S,h);
    BER(i) = nnz(bh ~= b)/numel(b);
    EVM(i) = evm_percent(xh,X);
    assert(BER(i) == 0, 'Ненулевая BER без шума в канале %d.', i);
end

baseChecks = table({'A';'B'},BER,EVM,'VariableNames', ...
    {'channel','BER','EVM_percent'});
fprintf('\nОбщая часть. Задание 1: QPSK, %d символов, %d бит, %d активных поднесущих.\n', ...
    S,numel(b),c.Nu);
fprintf('Общая часть. Задание 2: 20 OFDM-символов, %d отсчётов, CP=%d.\n', ...
    20*c.symSamples,c.Ncp);
fprintf('Общая часть. Задание 3: канал A без шума: BER=%g, EVM=%.3g%%.\n', ...
    baseChecks.BER(1),baseChecks.EVM_percent(1));

writetable(baseChecks,fullfile(c.resultsDir,'base_checks.csv'));

rng(c.seedPreamble,'twister');
pre = make_preamble(c);
xpre = pre(c.Ncp+1:end);
assert(norm(xpre(1:c.L)-xpre(c.L+1:end)) < 1e-12, ...
    'Половины преамбулы не совпадают.');
end
