function p = make_preamble(c)
% MAKE_PREAMBLE Две одинаковые половины L=32 после CP.
% Чётные активные тоны дают период N/2; sqrt(2) сохраняет мощность 52/64.
kEven = c.k(mod(c.k,2)==0);
b = rand(2*numel(kEven),1)>0.5;
q = qpsk_mod(b);
grid = zeros(c.N,1);
grid(mod(kEven,c.N)+1) = sqrt(2)*q;
x = sqrt(c.N)*ifft(grid);
x = [x(1:c.L); x(1:c.L)];
p = [x(end-c.Ncp+1:end); x];
end
