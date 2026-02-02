function dx= Dinamica(t,x)

Ip = 0.0079; %kgm^2 
Mc = 0.7031; %kg 
lp = 0.3302; %m 
Mp = 0.23; %kg 
Fc = 0; %N 
Beq = 4.3; % Ns/m 
g = 9.81; %m/s^2 
Bp = 0.0024; %Nms/rad

x_pos = x(1);
x_vel = x(2);
alfa = x(3);
alfa_puntito = x(4);

denominador = (Mc + Mp)*Ip + Mc*Mp*lp^2 + Mp^2*lp^2*sin(alfa)^2;

alfa_2puntos = ((Mc + Mp)*Mp*g*lp*sin(alfa) - (Mc + Mp)*Bp*alfa_puntito + Fc*Mp*lp*cos(alfa) - Mp^2*lp^2*alfa_puntito^2*sin(alfa)*cos(alfa) - Beq*Mp*lp*x_vel*cos(alfa) )/(denominador);

x_2puntos = ((Ip + Mp*lp^2)*Fc + Mp^2*lp^2*g*cos(alfa)*sin(alfa) - (Ip + Mp*lp^2)*Beq*x_vel - (Ip*Mp*lp - Mp^2*lp^3)*alfa_puntito^2*sin(alfa) - Mp*lp*alfa_puntito*cos(alfa)*Bp)/ (denominador); 

dx = zeros(4,1);

dx(1) = x_vel;
dx(2) = x_2puntos;
dx(3) = alfa_puntito;
dx(4) = alfa_2puntos;

end
