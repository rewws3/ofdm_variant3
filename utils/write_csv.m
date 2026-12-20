function write_csv(filename,header,data)
% WRITE_CSV Запись чисел без потери точности.
fid=fopen(filename,'w');
assert(fid~=-1,'Не удалось записать %s.',filename);
cleanup=onCleanup(@()fclose(fid)); %#ok<NASGU>
fprintf(fid,'%s\n',header);
format=[repmat('%.17g,',1,size(data,2)-1) '%.17g\n'];
fprintf(fid,format,data.');
end
