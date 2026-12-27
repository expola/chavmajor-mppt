% Este Programa Contem o Modelo de um Arranjo Fotovotaico

IP = iL; % Corrente do Painel = Corrente de Entrada do Boost

Ig = (Isc + Ki*(T-Tr))*(Ga/100); % Generated current under a given irradiance
Isat = (Ior*(T/Tr)^3)*exp((q*Ego)/(k*T)*((1/Tr)-(1/T))); % Reverse saturation current

VP = abs(Nps*((A*k*T)/q)*log(1-((IP-Ig*Npp)/Isat))); % PV array output voltage
PP = VP * IP; % PV array output potencia
if (PP < 0) PP = 0; end