% Furnace wall with three layers, and a plate with uniform internal heating.
clear; close all;
wall = [5 5 0; 2 10 0; 4 1 0];
[x,T,q] = heat_fvm_1d(wall,struct('T',560,'h',25),struct('T',16,'h',25));
fprintf('heat flux through the wall: %.3f W/m^2\n',q(1));
[x2,T2,q2] = heat_fvm_1d([0.02 200 80e6],struct('T',140),struct('T',120));
fprintf('heated plate: left %.4g, right %.4g W/m^2, peak %.1f\n',q2,max(T2));
figure('Color','w','Position',[100 100 850 330]);
subplot(1,2,1); plot(x,T,'LineWidth',1.8); xline([5 7],'--'); grid on; xlabel('x (m)'); ylabel('T'); title('3-layer wall, convection on both sides');
subplot(1,2,2); plot(x2*1e3,T2,'r','LineWidth',1.8); grid on; xlabel('x (mm)'); ylabel('T'); title('internal heating 80 MW/m^3');
saveas(gcf,'example.png');
