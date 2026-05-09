function ef = prolongate(ec,n)

nc = (n-1)/2;

P1D = sparse([],[],[],n,nc);

for i = 1:nc
    P1D(2*i,i) = 1;
end

P = kron(P1D,P1D);

ef = P * ec;

end