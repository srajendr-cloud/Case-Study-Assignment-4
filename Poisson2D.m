function A = Poisson2D(n)

e = ones(n,1);

T = spdiags([-e 4*e -e],[-1 0 1],n,n);

I = speye(n);

A = kron(I,T) + kron(spdiags([-e -e],[-1 1],n,n),-I);

end