function write_parameters(c,runtime)
% WRITE_PARAMETERS Текстовый протокол параметров для воспроизводимости.
fid=fopen(fullfile(c.resultsDir,'parameters.txt'),'w');
assert(fid~=-1,'Не удалось сохранить параметры.');
cleanup=onCleanup(@()fclose(fid)); %#ok<NASGU>
fprintf(fid,'MATLAB: %s\n',runtime);
fprintf(fid,'N=%d, Fs=%g Hz, CP=%d, active tones=%d, bits/symbol=%d\n', ...
    c.N,c.fs,c.Ncp,c.Nu,c.bitsPerSymbol);
fprintf(fid,'k=%s\nbins=%s\nhB=%s\n',mat2str(c.k.'),mat2str(c.bins.'),mat2str(c.hB.',17));
fprintf(fid,'Es=%g, Eb=%g (CP excluded); base N0=Eb/10^(EbN0/10)\n',c.Es,c.Eb);
fprintf(fid,'EbN0_dB=%s; bits/point=%d\n',mat2str(c.EbN0dB),c.baseSymbols*c.bitsPerSymbol);
fprintf(fid,'CFO: epsilon=%s; preamble half L=%d; data symbols=%d\n',mat2str(c.eps),c.L,c.dataSymbols);
fprintf(fid,'CFO BER: EsN0=%g dB, frames/point=%d\n',c.berSNRdB,c.berFrames);
fprintf(fid,'CFO RMSE: epsilon=%g, EsN0_dB=%s, frames/point=%d\n', ...
    c.rmseEps,mat2str(c.rmseSNRdB),c.rmseFrames);
fprintf(fid,'CFO noise: N0=Es/10^(EsN0/10)\n');
fprintf(fid,'Seeds checks/base/preamble/BER/RMSE/constellation/rotation=%d/%d/%d/%d/%d/%d/%d\n', ...
    c.seedChecks,c.seedBase,c.seedPreamble,c.seedBER,c.seedRMSE,c.seedConstellation,c.seedRotation);
fprintf(fid,'Payload rate without preamble=%g bit/s; framed rate=%g bit/s\n', ...
    c.bitsPerSymbol/c.symbolTime,c.dataSymbols*c.bitsPerSymbol/((c.dataSymbols+1)*c.symbolTime));
end
