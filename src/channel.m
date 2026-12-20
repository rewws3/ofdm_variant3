function [received,w] = channel(signal,h,N0)
% CHANNEL Непрерывная линейная свёртка, затем комплексный АБГШ.
clean = filter(h(:),1,signal(:));
received = clean+awgn_samples(size(clean),N0);
% Фактически добавленный шум, в том числе при учёте округления.
w = received-clean;
end
