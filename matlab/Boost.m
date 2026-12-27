% Conversor Boost
Vo = Vo + ( iL*(1-S) - (Vo/R_Boost) )*Passo/C_Boost;
iL = iL + ( VP - Vo*(1-S) )*Passo/L_Boost;