function c = config()
% CONFIG Параметры общей части задания и варианта 3

c.N = 64;
c.Ncp = 16;
c.fs = 20e6;

% Активные поднесущие: k = -26...-1, 1...26
c.k = [-26:-1, 1:26].';
c.bins = mod(c.k, c.N) + 1;      % индексы БПФ без сдвига
c.Nu = numel(c.k);
c.Es = 1;
c.bitsPerSymbol = 2*c.Nu;
c.symSamples = c.N + c.Ncp;
c.symbolTime = c.symSamples/c.fs;
c.Eb = c.Es/2;  % без учёта CP

% Канал A и канал B
c.hA = 1;
c.hB = zeros(9, 1);
c.hB([1 4 9]) = [1 0.5 0.25];
c.hB = c.hB / norm(c.hB);

% Общая часть
c.EbN0dB = 0:2:10;
c.baseTargetBits = 100000;
c.baseSymbols = ceil(c.baseTargetBits / c.bitsPerSymbol);

% Вариант 3
c.L = 32;
c.dataSymbols = 7;
c.eps = [-0.4 -0.2 0 0.1 0.2 0.4];
c.berSNRdB = 12;
c.berFrames = 300;               % 7*104*300 = 218400 бит на точку
c.rmseEps = 0.2;
c.rmseSNRdB = [0 4 8 12 16];
c.rmseFrames = 300;

% Фиксированные seed для воспроизводимости
c.seedChecks = 3101;
c.seedBase = 3102;
c.seedPreamble = 3103;
c.seedBER = 3104;
c.seedRMSE = 3105;
c.seedConstellation = 3106;
c.seedRotation = 3107;
c.resultsDir = fullfile(fileparts(mfilename('fullpath')),'results');
end
