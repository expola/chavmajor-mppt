% Porcentagem do Programa Rodado
if (Tempo_decorrido >= T_final/10)
   Tempo_decorrido = 0;
   Percent = Percent + 1;
   disp(['passados ' num2str((Percent-1)*10) '%' ]);
end
Armazena = Armazena + 1;
Tempo_decorrido = Tempo_decorrido + Passo;