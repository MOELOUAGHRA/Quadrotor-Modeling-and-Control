function [w1,w2,w3,w4,wr] = algorithme_mixage_moteur(U1,Uphi,Utheta,Upsi)
% Appendix 3. Inputs follow the report's mixer convention.
b = 2.9842e-3;
d = 3.232e-2;
M = [ b,  b,  b,  b;
      0, -b,  0,  b;
     -b,  0,  b,  0;
      d, -d,  d, -d ];
omega_cr = M \ [U1; Uphi; Utheta; Upsi];
w = sqrt(max(omega_cr,0));
w1 = w(1); w2 = w(2); w3 = w(3); w4 = w(4);
wr = -w1 + w2 - w3 + w4;
end
