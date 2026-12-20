function epsilonHat = estimate_cfo(r,c)
% ESTIMATE_CFO Оценка по повтору, начало преамбулы известно.
assert(numel(r)>=c.Ncp+2*c.L,'Преамбула неполная.');
r1 = r(c.Ncp+1:c.Ncp+c.L);
r2 = r(c.Ncp+c.L+1:c.Ncp+2*c.L);
P = sum(conj(r1).*r2);
epsilonHat = c.N*angle(P)/(2*pi*c.L);
end
