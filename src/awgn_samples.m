function w = awgn_samples(sz,N0)
% AWGN_SAMPLES Комплексный шум, дисперсия каждой квадратуры N0/2.
% Бокс — Мюллер используется для сохранения исходной случайной выборки.
assert(isscalar(N0) && isfinite(N0) && N0>=0,'Неверная дисперсия шума.');
if N0==0
    w = zeros(sz);
    return
end
u = max(rand(sz),realmin);
v = rand(sz);
w = sqrt(N0/2)*sqrt(-2*log(u)).*exp(1j*2*pi*v);
end
