function [tx,X,grid,x] = ofdm_tx(b,c)
% OFDM_TX Каждый столбец содержит один OFDM-символ.
assert(size(b,1)==c.bitsPerSymbol,'Нужны полные OFDM-символы.');
X = qpsk_mod(b);
grid = zeros(c.N,size(b,2));
grid(c.bins,:) = X;
x = sqrt(c.N)*ifft(grid,c.N,1);
withCP = [x(end-c.Ncp+1:end,:); x];
tx = withCP(:);
end
