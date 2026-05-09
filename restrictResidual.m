function rc = restrictResidual(r,n)

R1D = sparse((1:(n-1)/2),2:2:n-1,1,(n-1)/2,n);

R = kron(R1D,R1D);

rc = R * r;

end