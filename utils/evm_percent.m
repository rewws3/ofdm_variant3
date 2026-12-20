function e = evm_percent(Xhat,X)
% EVM_PERCENT СКО ошибки, нормированное на энергию переданных символов.
assert(isequal(size(Xhat),size(X)) && sum(abs(X(:)).^2)>0);
e = 100*sqrt(sum(abs(Xhat(:)-X(:)).^2)/sum(abs(X(:)).^2));
end
