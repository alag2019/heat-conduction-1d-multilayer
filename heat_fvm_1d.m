function [x,T,q] = heat_fvm_1d(layers,left,right,ncell)
%HEAT_FVM_1D  Steady 1D heat conduction through layers, finite-volume method.
%   layers  [thickness (m), conductivity (W/m/K), volumetric heating (W/m^3)]
%   left, right boundary: struct('T',value) fixed surface temperature, or
%                         struct('T',fluid temperature,'h',W/m^2/K) convection
%   ncell   cells per layer (default 50)
%   x, T    surface and cell-centre positions and temperatures
%   q       heat flux (W/m^2, +x direction) through the [left right] surfaces
if nargin < 4, ncell = 50; end
nl = size(layers,1); c = ones(ncell,1); h = kron(layers(:,1)/ncell,c); k = kron(layers(:,2),c);
S = kron(layers(:,3),c).*h; n = nl*ncell;
g = 1./(h(1:n-1)./(2*k(1:n-1))+h(2:n)./(2*k(2:n)));   % harmonic interface conductance
gl = 1/(h(1)/(2*k(1))+film(left)); gr = 1/(h(n)/(2*k(n))+film(right));
D = [gl; g]+[g; gr];
M = spdiags([[-g;0] D [0;-g]],-1:1,n,n);
b = S; b(1) = b(1)+gl*left.T; b(n) = b(n)+gr*right.T;
Tc = M\b; q = [gl*(left.T-Tc(1)), gr*(Tc(n)-right.T)];
e = [0; cumsum(h)]; x = [0; (e(1:n)+e(2:n+1))/2; e(end)];
T = [left.T-q(1)*film(left); Tc; right.T+q(2)*film(right)];
end
function r = film(b)
if isfield(b,'h') && ~isempty(b.h), r = 1/b.h; else, r = 0; end
end
