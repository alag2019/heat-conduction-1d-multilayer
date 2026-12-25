% 1) thermal-resistance solution of a 3-layer wall with convection (exact)
w = [5 5 0; 2 10 0; 4 1 0]; [~,T,q] = heat_fvm_1d(w,struct('T',560,'h',25),struct('T',16,'h',25),7);
qe = (560-16)/(2/25+sum(w(:,1)./w(:,2)));
assert(max(abs(q/qe-1)) < 1e-10 && abs(T(1)-(560-qe/25)) < 1e-8,'wall');
% 2) heated plate: parabola
L = 0.02; k = 200; S = 80e6; [x,T] = heat_fvm_1d([L k S],struct('T',140),struct('T',120),100);
Te = -S/(2*k)*x.^2+(S/(2*k)*L^2-20)/L*x+140;
assert(max(abs(T-Te)) < 1e-3*(max(Te)-120),'plate %g',max(abs(T-Te)));
% 3) energy balance with sources in one of several layers
[~,~,q] = heat_fvm_1d([1e-3 1 0; 2e-6 0.2 1e9; 5e-4 100 0],struct('T',20,'h',10),struct('T',20));
assert(abs((q(2)-q(1))/(1e9*2e-6)-1) < 1e-9,'energy balance');
disp('PASS heat-conduction-1d-multilayer');
