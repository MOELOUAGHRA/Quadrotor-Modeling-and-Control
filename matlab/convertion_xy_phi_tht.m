function [phi_d, theta_d] = convertion_xy_phi_tht(U1,Ux,Uy,phi,tht,psi)
% Horizontal commands to roll and pitch, Appendix 2. Requires nonzero Uz.
m = 0.486;
Uz = (U1/m)*cos(phi)*cos(tht);
theta_d = atan((Ux*cos(psi) + Uy*sin(psi))/Uz);
phi_d = atan(cos(theta_d)*(Ux*sin(psi) - Uy*cos(psi))/Uz);
end
