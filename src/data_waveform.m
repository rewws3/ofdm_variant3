function [b,X,tx] = data_waveform(c,S)
% DATA_WAVEFORM Независимые случайные биты и непрерывный поток OFDM.
b = rand(c.bitsPerSymbol,S)>0.5;
[tx,X] = ofdm_tx(b,c);
end
