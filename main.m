function main()
% MAIN Общая часть и вариант 3. Запуск из корневой папки: main
root=fileparts(mfilename('fullpath'));
addpath(fullfile(root,'src'));
addpath(fullfile(root,'experiments'));
addpath(fullfile(root,'utils'));
c=config();
if ~exist(c.resultsDir,'dir'), mkdir(c.resultsDir); end
runtime=version;
started=tic;
fprintf('OFDM: вариант 3 — частотная синхронизация.\n');
fprintf('MATLAB: %s\nЗапуск: %s\n',runtime,datestr(now,31));
try
    fprintf('N=%d, Fs=%g Hz, CP=%d; %d активных поднесущих; %d бит/символ\n', ...
        c.N,c.fs,c.Ncp,c.Nu,c.bitsPerSymbol);
    [pre,baseChecks]=run_checks(c);
    base=experiment_base(c);
    experiment_channel_b(baseChecks);
    zero=experiment_cfo_noiseless(c,pre);
    ber=experiment_cfo_ber(c,pre);
    rmse=experiment_cfo_rmse(c,pre);
    example=experiment_constellation(c,pre);
    save(fullfile(c.resultsDir,'results.mat'),'c','pre','base','zero', ...
        'ber','rmse','example','runtime','-v7');
    save(fullfile(c.resultsDir,'parameters.mat'),'c','-v7');
    write_parameters(c,runtime);
    fid=fopen(fullfile(c.resultsDir,'run_info.txt'),'w');
    assert(fid~=-1,'Не удалось сохранить протокол.');
    fprintf(fid,'Версия MATLAB: %s\n',runtime);
    fprintf(fid,'Используется только базовый MATLAB\n');
    fprintf(fid,'N=%d, CP=%d, Fs=%g Гц\n',c.N,c.Ncp,c.fs);
    fprintf(fid,'Кадров на точку BER: %d\nКадров на точку RMSE: %d\n',c.berFrames,c.rmseFrames);
    fclose(fid);
    fprintf('Все проверки пройдены. Время %.2f с. Результаты: results/\n',toc(started));
catch err
    fprintf('Ошибка запуска: %s\n',err.message);
    rethrow(err);
end
end
