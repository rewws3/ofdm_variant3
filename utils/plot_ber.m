function plot_ber(x,y,bits,marker,col,label)
% PLOT_BER На логарифмической оси нулевые результаты отмечаются отдельно
% В CSV сохраняется измеренный ноль. Маркер 1/Nбит — не оценка истинной BER
x=x(:); y=y(:); bits=bits(:);
displayY=y; displayY(y==0)=1./bits(y==0);
semilogy(x,displayY,'-','Color',col,'LineWidth',1.5,'DisplayName',label);
hold on;
ix=y>0;
semilogy(x(ix),y(ix),marker,'LineStyle','none','Color',col, ...
    'MarkerFaceColor',col,'HandleVisibility','off');
ix=y==0;
if any(ix)
    semilogy(x(ix),displayY(ix),'v','LineStyle','none','Color',col, ...
        'MarkerSize',7,'MarkerFaceColor','none','HandleVisibility','off');
end
end
