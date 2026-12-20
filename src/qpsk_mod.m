function X = qpsk_mod(b)
% QPSK_MOD Биты I и Q чередуются в каждом столбце, Es = 1.
assert(mod(size(b,1),2)==0 && all(b(:)==0 | b(:)==1),'Неверные биты QPSK.');
X = ((1-2*double(b(1:2:end,:))) + 1j*(1-2*double(b(2:2:end,:))))/sqrt(2);
end
