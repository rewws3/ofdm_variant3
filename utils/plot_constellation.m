function plot_constellation(y,ref,lim)
% PLOT_CONSTELLATION Принятые и идеальные точки QPSK.
plot(real(y),imag(y),'o','MarkerSize',4,'Color',[0 0.35 0.75]); hold on;
plot(real(ref),imag(ref),'kx','MarkerSize',10,'LineWidth',1.7);
axis square; axis([-lim lim -lim lim]); grid on;
xlabel('I'); ylabel('Q');
legend('Принятые точки','Идеальные точки QPSK','Location','southoutside');
end
