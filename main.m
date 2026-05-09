clear;
clc;

p = 5;

n = 2^p - 1;

A = Poisson2D(n);

f = rand(n^2,1);

u = zeros(n^2,1);

numCycles = 10;

residuals = zeros(numCycles,1);

for k = 1:numCycles

    u = Vcycle(A,f,u,n);

    r = f - A*u;

    residuals(k) = norm(r,2);

end

figure;

semilogy(1:numCycles,residuals,'-o','LineWidth',2);

xlabel('V-cycle iteration');

ylabel('Residual norm ||r||_2');

title('Multigrid V-cycle Convergence');

grid on;