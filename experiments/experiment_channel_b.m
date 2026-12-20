function result = experiment_channel_b(baseChecks)
% EXPERIMENT_CHANNEL_B Выводит результат проверки канала B без шума.
fprintf('\nОбщая часть. Задание 5. Канал B без шума:\n');
disp(baseChecks);
fprintf('BER канала B = %g, EVM = %.3g%%.\n', ...
    baseChecks.BER(2),baseChecks.EVM_percent(2));
result = baseChecks;
end
