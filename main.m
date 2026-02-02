clear; clc; 
T = [0 10];
x0=[0;0;pi/180; 0 ];
[t,x ] = ode45(@Dinamica, T, x0);
figure 
plot(t, x );