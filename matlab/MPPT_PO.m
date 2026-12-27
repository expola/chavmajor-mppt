% Algoritmo MPPT P&O

PP = VP * IP; % Potencia Nova

DeltaV_PO = VP - VP_Anterior_PO;
DeltaP_PO = PP - P_Anterior_PO;
    if DeltaP_PO == 0 
        VP_ref_PO = VP_ref_PO;
    elseif DeltaP_PO > 0
        VP_ref_PO = VP_ref_PO + DeltaV_PO;
    else
        VP_ref_PO = VP_ref_PO - DeltaV_PO;
    end 
if Vo==0
    Vo = 0.00001;
end
    D_PO = 1-(VP_ref_PO/Vo);
    P_Anterior_PO = PP;
    VP_Anterior_PO = VP;
    
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Chaveamento do Conversor %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if tempo >= (D_PO*T_chav + t_num_chav_PO)
   S_PO = 0; % Chave off
end
if abs(tempo - (T_chav + t_num_chav_PO)) < epsilon
   S_PO = 1; % Chave on
   t_num_chav_PO = t_num_chav_PO + T_chav;
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Fim do Chaveamento do Conversor %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

S = S_PO;