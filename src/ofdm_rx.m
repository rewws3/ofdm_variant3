function [Xhat,bhat] = ofdm_rx(rx,c,S,h)
% OFDM_RX Известное начало символов, удаление CP, БПФ, ZF по H[k].
assert(numel(rx)==S*c.symSamples,'Несоответствие длины сигнала.');
r = reshape(rx,c.symSamples,S);
Y = fft(r(c.Ncp+1:end,:),c.N,1)/sqrt(c.N);
H = fft(h(:),c.N,1);
Xhat = bsxfun(@rdivide,Y(c.bins,:),H(c.bins));
bhat = qpsk_demod(Xhat);
end
