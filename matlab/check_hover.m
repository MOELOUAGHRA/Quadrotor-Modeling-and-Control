% Run in the matlab folder. These checks exercise individual blocks.
thrust = 0.486*9.81;
tol = 1e-10;
[w1,w2,w3,w4,wr] = algorithme_mixage_moteur(thrust,0,0,0);
w = [w1 w2 w3 w4];
assert(all(w > 0) && max(w)-min(w) < tol);
assert(abs(sum(w.^2)*2.9842e-3-thrust) < tol && abs(wr) < tol);
[p,q,r,x,y,z] = les_dynamiques(0,0,0,0,0,0,0,0,0,thrust,0,0,0,wr);
assert(max(abs([p q r x y z])) < tol);
[phi,theta] = convertion_xy_phi_tht(thrust,0,0,0,0,0);
assert(max(abs([phi theta])) < tol);
[~,theta] = convertion_xy_phi_tht(thrust,1,0,0,0,0);
assert(theta > 0);
[~,~,~,~,~,z] = les_dynamiques(0,0,0,0,0,0,0,0,0,0,0,0,0,0);
assert(abs(z+9.81) < tol);
disp('Mixer, hover, tilt direction and free fall checks passed.')
