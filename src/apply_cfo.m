function r = apply_cfo(x,epsilon,n,N)
% APPLY_CFO Внесение CFO или компенсация с обратным знаком.
% n=0,...,639 для всего кадра, включая преамбулу и CP.
assert(iscolumn(x) && iscolumn(n) && numel(x)==numel(n),'Неверные размеры кадра.');
r = x.*exp(1j*2*pi*epsilon*n/N);
end
