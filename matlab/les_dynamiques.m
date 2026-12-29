function [phi2pts,tht2pts,psi2pts,x2pts,y2pts,z2pts] = les_dynamiques( ...
    phipt,thtpt,psipt,xpt,ypt,zpt,phi,tht,psi,U1,U_phi,U_tht,U_psi,wr)
% Translational and angular accelerations, as printed in Appendix 1.
% Scalar inputs, angles in radians. The original squared drag terms are preserved.
Ix = 3.8278e-3;
Iy = 3.8278e-3;
Iz = 7.6566e-3;
Jr = 2.8385e-5;
kfax = 5.567e-4;
kfay = kfax;
kfaz = 6.354e-4;
m = 0.486;
kftx = 5.5670e-4;
kfty = 5.5670e-4;
kftz = 6.3540e-4;
g = 9.81;

ux = cos(phi)*sin(tht)*cos(psi) + sin(phi)*sin(psi);
uy = cos(phi)*sin(psi)*sin(tht) - sin(phi)*cos(psi);
x2pts = (U1/m)*ux - (kftx/m)*xpt;
y2pts = (U1/m)*uy - (kfty/m)*ypt;
z2pts = (U1/m)*cos(phi)*cos(tht) - g - (kftz/m)*zpt;

phi2pts = thtpt*psipt*(Iy-Iz)/Ix + U_phi/Ix - Jr*wr*thtpt/Ix - (kfax/Ix)*phipt^2;
tht2pts = phipt*psipt*(Iz-Ix)/Iy + U_tht/Iy - Jr*wr*phipt/Iy - (kfay/Iy)*thtpt^2;
psi2pts = phipt*thtpt*(Ix-Iy)/Iz + U_psi/Iz - (kfaz/Iz)*psipt^2;
end
