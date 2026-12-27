% Algoritmo MPPT Fuzzy

PP = VP * IP; % Potencia Nova

DeltaP_Fuzzy = PP - P_Anterior_Fuzzy;
if DeltaP_Fuzzy > 5 DeltaP_Fuzzy = 5; end
if DeltaP_Fuzzy < -5 DeltaP_Fuzzy = -5; end

DeltaI_Fuzzy = IP - IP_Anterior_Fuzzy;
if DeltaI_Fuzzy > 0.2 DeltaP_Fuzzy = 0.2; end
if DeltaI_Fuzzy < -0.2 DeltaP_Fuzzy = -0.2; end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Algoritmo de Controle da Potencia do Painel %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
D_Fuzzy = evalfis(f, [DeltaP_Fuzzy DeltaI_Fuzzy]);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Fim do Algoritmo de Controle da Potencia do Painel %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

P_Anterior_Fuzzy = PP;
IP_Anterior_Fuzzy = IP;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Chaveamento do Conversor %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if tempo >= (D_Fuzzy*T_chav + t_num_chav_Fuzzy)
   S_Fuzzy = 0; % Chave off
end
if abs(tempo - (T_chav + t_num_chav_Fuzzy)) < epsilon
   S_Fuzzy = 1; % Chave on
   t_num_chav_Fuzzy = t_num_chav_Fuzzy + T_chav;
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Fim do Chaveamento do Conversor %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

S = S_Fuzzy;