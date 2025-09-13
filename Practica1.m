function dz=pract1(t,z)
%Parametros
Ip=0.0079;
Mc=0.7031;
lp=0.3302;
Mp=0.23;
Fc=0;
Beq=4.3;
g=9.81;
Bp=0.0024;

dz=zeros(4,1);

%Espacio de estados
dz(1)= z(2);
dz(2)=((Ip+Mp*lp^2)*Fc+Mp^2*lp^2*g*cos(z(3))*sin(z(3))-(Ip+Mp*lp^2)*Beq*z(2)-(Ip*Mp*lp-Mp^2*lp^3)*z(4)^2*sin(z(3))-Mp*lp*z(4)*cos(z(3))*Bp)/(((Mc+Mp)*Ip)+Mc*Mp*lp^2+Mp^2*lp^2*sin(z(3))^2);
dz(3)=z(4);
dz(4)=((Mc+Mp)*Mp*g*lp*sin(z(3))-(Mc+Mp)*Bp*z(4)+Fc*Mp*lp*cos(z(3))-Mp^2*lp^2*z(4)^2*sin(z(3))*cos(z(3))-Beq*Mp*lp*z(2)*cos(z(3)))/((Mc+Mp)*Ip+Mc*Mp*lp^2+Mp^2*lp^2*sin(z(3))^2);
end

[t, x] = ode45(@pract1, [0 5], [0, 0, 0.017, 0]);

figure(1);
subplot(2,2,1);
plot(t, x(:, 1)); % Grafica la primera variable de estado
xlabel('Tiempo (s)');
ylabel('Estado 1');

figure(1);
subplot(2,2,2);
plot(t, x(:, 2)); % Grafica la segunda variable de estado
xlabel('Tiempo (s)');
ylabel('Estado 2');

figure(1);
subplot(2,2,3);
plot(t, x(:, 3)); % Graficar la tercera variable de estado
xlabel('Tiempo (s)');
ylabel('Estado 3');

figure(1);
subplot(2,2,4);
plot(t, x(:, 4)); % Graficar la cuarta variable de estado
xlabel('Tiempo (s)');
ylabel('Estado 4');