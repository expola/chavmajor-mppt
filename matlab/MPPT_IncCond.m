% Algoritmo MPPT Condutancia Incremental

PP = VP * IP; % Potencia Nova

DeltaV_IncCond = VP - VP_Anterior_IncCond;
DeltaI_IncCond = IP - IP_Anterior_IncCond;
ModDeltaV = abs(DeltaV_IncCond);
if DeltaV_IncCond == 0
    if DeltaI_IncCond == 0
        VP_ref_IncCond = VP_ref_IncCond;
    elseif DeltaI > 0
        VP_ref_IncCond = VP_ref_IncCond + ModDeltaV;
    else
        VP_ref_IncCond = VP_ref_IncCond - ModDeltaV;
    end
else
    dIdV = DeltaI_IncCond / DeltaV_IncCond;
    if dIdV == -IP/VP
        VP_ref_IncCond = VP_ref_IncCond;
    elseif dIdV > -IP/VP
        VP_ref_IncCond = VP_ref_IncCond + ModDeltaV;
    else
        VP_ref_IncCond = VP_ref_IncCond - ModDeltaV;
    end
end
if Vo==0
    Vo = 0.00001;
end
D_IncCond = 1-(VP_ref_IncCond/Vo);
IP_Anterior_IncCond = IP;
VP_Anterior_IncCond = VP;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Chaveamento do Conversor %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if tempo >= (D_IncCond*T_chav + t_num_chav_IncCond)
   S_IncCond = 0; % Chave off
end
if abs(tempo - (T_chav + t_num_chav_IncCond)) < epsilon
   S_IncCond = 1; % Chave on
   t_num_chav_IncCond = t_num_chav_IncCond + T_chav;
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Fim do Chaveamento do Conversor %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

S = S_IncCond;