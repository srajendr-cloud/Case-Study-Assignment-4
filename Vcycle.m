function u = Vcycle(A,f,u,n)

omega = 2/3;

presmooth = 3;
postsmooth = 3;

% Pre-smoothing
u = weightedJacobi(A,f,u,omega,presmooth);

% Compute residual
r = f - A*u;

% Direct solve on smallest grid
if n <= 3

    e = A\r;

else

    % Restrict residual
    rc = restrictResidual(r,n);

    % Coarse grid size
    nc = (n-1)/2;

    % Coarse grid matrix
    Ac = Poisson2D(nc);

    % Initial guess on coarse grid
    ec = zeros(nc^2,1);

    % Recursive V-cycle call
    ec = Vcycle(Ac,rc,ec,nc);

    % Prolongate correction
    ef = prolongate(ec,n);

    % Correct fine-grid solution
    u = u + ef;

end

% Post-smoothing
u = weightedJacobi(A,f,u,omega,postsmooth);

end