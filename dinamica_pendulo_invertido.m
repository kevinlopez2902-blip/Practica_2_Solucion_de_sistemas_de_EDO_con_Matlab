function dxdt = dinamica_pendulo_invertido(x, params)

% Parametros del sistema
Ip  = params(1);
Mc  = params(2);
lp  = params(3);
Mp  = params(4);
Fc  = params(5);
Beq = params(6);
g   = params(7);
Bp  = params(8);

xc        = x(1);
xc_dot    = x(2);
alpha     = x(3);
alpha_dot = x(4);

dxdt = zeros(4,1);

% Denominador
D = (Mc + Mp)*Ip + Mc*Mp*lp^2 + Mp^2*lp^2*sin(alpha)^2;

% aceleracion de xc
xc_ddot = ( (Ip + Mp*lp^2)*Fc + Mp^2*lp^2*g*cos(alpha)*sin(alpha) ...
    - (Ip + Mp*lp^2)*Beq*xc_dot ...
    - (Ip*Mp*lp + Mp^2*lp^3)*alpha_dot^2*sin(alpha) ...
    - Mp*lp*alpha_dot*cos(alpha)*Bp ) / D;

% aceleracion de alpha
alpha_ddot = ( (Mc + Mp)*Mp*g*lp*sin(alpha) - (Mc + Mp)*Bp*alpha_dot ...
    + Fc*Mp*lp*cos(alpha) - Mp^2*lp^2*alpha_dot^2*sin(alpha)*cos(alpha) ...
    - Beq*Mp*lp*xc_dot*cos(alpha) ) / D;

dxdt(1) = xc_dot;
dxdt(2) = xc_ddot;
dxdt(3) = alpha_dot;
dxdt(4) = alpha_ddot;

end