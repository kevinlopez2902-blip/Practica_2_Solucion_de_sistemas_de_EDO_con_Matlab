% archivo principal

%% PARAMETROS

Ip  = 0.0079;   
Mc  = 0.7031;   
lp  = 0.3302;  
Mp  = 0.23;     
Fc  = 0;        
Beq = 4.3;      
g   = 9.81;     
Bp  = 0.0024;   

params = [Ip, Mc, lp, Mp, Fc, Beq, g, Bp];

%% CONDICIONES INICIALES
alpha0     = deg2rad(1);   
xc0        = 0;            
alpha_dot0 = 0;             
xc_dot0    = 0;           

% Vector de estado: [xc; xc_dot; alpha; alpha_dot]
x_inicial = [xc0; xc_dot0; alpha0; alpha_dot0];

%% TIEMPO DE SIMULACION
t_inicio = 0;
t_final  = 30;
tspan = [t_inicio t_final];

%% SOLUCION CON ODE45
[t, x] = ode45(@(t,x) dinamica_pendulo_invertido(x, params), tspan, x_inicial);

%% GRAFICAS
plot(t, x(:,1));
figure;
plot(t, x(:,3));