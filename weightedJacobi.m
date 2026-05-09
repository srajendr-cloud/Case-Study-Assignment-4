function u = weightedJacobi(A,f,u,omega,steps)

D = diag(diag(A));

for k = 1:steps

    u = u + omega * (D \ (f - A*u));

end

end