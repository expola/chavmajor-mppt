% Plotagem dos Graficos
figure(1)
plot(out(:,1),out(:,5))
hold on
plot(out(:,1),out(:,6))
title('Potencia Fornecida pelo Painel Fotovoltaico')
xlabel('tempo (seg)')
ylabel('Potencia (W)')

figure(2)
plot(out(:,1),out(:,4))
title('Corrente de Entrada do Conversor (Boost)')
xlabel('tempo (seg)')
ylabel('Corrente (A)')

figure(3)
plot(out(:,1),out(:,3))
title('Tensao de Entrada do Conversor (Boost)')
xlabel('tempo (seg)')
ylabel('Tensao (V)')

figure(4)
plot(out(:,1),out(:,2))
title('Tensao de Saida do Conversor (Boost)')
xlabel('tempo (seg)')
ylabel('Tensao (V)')