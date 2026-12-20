function b = qpsk_demod(X)
% QPSK_DEMOD Нулевому биту соответствует положительная координата.
b = false(2*size(X,1),size(X,2));
b(1:2:end,:) = real(X)<0;
b(2:2:end,:) = imag(X)<0;
end
