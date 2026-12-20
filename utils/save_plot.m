function save_plot(fig,c,name)
% SAVE_PLOT Сохраняет PNG и редактируемый MATLAB FIG.
set(fig,'PaperPositionMode','auto');
print(fig,fullfile(c.resultsDir,[name '.png']),'-dpng','-r200');
set(fig,'Visible','on');
savefig(fig,fullfile(c.resultsDir,[name '.fig']));
close(fig);
end
