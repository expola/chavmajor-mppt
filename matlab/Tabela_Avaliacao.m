% --- Nomes das variáveis de resultado ---
data = out;

% --- Definição dos Intervalos de Tempo ---
tempo = data(:,1);
indices_int1 = find(tempo < 1);
indices_int2 = find(tempo >= 1 & tempo < 2);
indices_int3 = find(tempo >= 2);
indices_total = 1:length(tempo);
indices_regime_final_1 = find(tempo >= 0.5 & tempo < 1);
indices_regime_final_2 = find(tempo >= 1.5 & tempo < 2);
indices_regime_final_3 = find(tempo >= 2.5);

% --- Função Auxiliar para Métricas Anteriores ---
process_data = @(data, indices) ...
    [mean(data(indices, 5)), ...
     (sum(data(indices, 5)) / sum(data(indices, 6))) * 100, ...
     mean(abs(((data(indices, 6) - data(indices, 5)) ./ data(indices, 6)) * 100))];

% --- NOVA FUNÇÃO: Calcular o Tempo de Convergência ---
% Encontra o tempo para atingir e permanecer acima de 98% do alvo
function t_conv = calculate_convergence_time(data, interval_indices)
    tempo_local = data(interval_indices, 1);
    potencia_local = data(interval_indices, 5);
    potencia_alvo = mean(data(interval_indices, 6)); % Média da Pmax no intervalo
    
    threshold = 0.98 * potencia_alvo;
    
    % Encontra o primeiro índice onde a potência cruza o limiar de 98%
    first_cross_idx = find(potencia_local >= threshold, 1, 'first');
    
    t_conv = NaN; % Retorna NaN se nunca atingir
    if ~isempty(first_cross_idx)
        % A partir dali, verifica se a potência alguma vez cai abaixo do limiar
        if all(potencia_local(first_cross_idx:end) >= threshold)
            t_conv = tempo_local(first_cross_idx);
        else
            % Se cair, procura o último ponto onde estava abaixo e pega o próximo
            last_dip_idx = find(potencia_local(first_cross_idx:end) < threshold, 1, 'last');
            final_rise_idx = first_cross_idx + last_dip_idx;
            if final_rise_idx <= length(tempo_local)
                t_conv = tempo_local(final_rise_idx);
            end
        end
    end
end

% --- Processamento dos Dados por Intervalo ---
% (código anterior para P, nMPPT, Erro)
res_1 = process_data(data, indices_int1);
res_2 = process_data(data, indices_int2);
res_3 = process_data(data, indices_int3);
res_total = process_data(data, indices_total);

% --- Cálculo da Oscilação e do Tempo de Convergência ---
oscilacao1 = std(data(indices_regime_final_1, 5));
t_conv1 = calculate_convergence_time(data, indices_int1);
oscilacao2 = std(data(indices_regime_final_2, 5));
t_conv2 = calculate_convergence_time(data, indices_int2);
oscilacao3 = std(data(indices_regime_final_3, 5));
t_conv3 = calculate_convergence_time(data, indices_int3);

% --- Exibição da Tabela de Resultados COMPLETA ---
fprintf('===============================================================================================================\n');
fprintf('                         TABELA DE RESULTADOS COMPLETA PARA O ARTIGO\n');
fprintf('===============================================================================================================\n');

% Cabeçalho
fprintf('%-30s | %-30s | %-30s | %-30s\n', ...
    'Intervalo 1 (0-1s)', 'Intervalo 2 (1-2s)', 'Intervalo 3 (2-3s)', 'Média');

% Linha Pref
fprintf('%-30s | %-30s | %-30s | %-30s\n', ...
    sprintf('Pref(W): %-15.2f', 2691), ...
    sprintf('Pref(W): %-15.2f', 4240), ...
    sprintf('Pref(W): %-15.2f', 5848), ...
    '');

fprintf('---------------------------------------------------------------------------------------------------------------\n');

% Linha Pmpp
fprintf('%-30s | %-30s | %-30s | %-30s\n', ...
    sprintf('Pmpp(W): %-15.2f', res_1(1)), ...
    sprintf('Pmpp(W): %-15.2f', res_2(1)), ...
    sprintf('Pmpp(W): %-15.2f', res_3(1)), ...
    '');

% Linha nMPPT
fprintf('%-30s | %-30s | %-30s | %-30s\n', ...
    sprintf('nMPPT(%%): %-12.2f', res_1(2)), ...
    sprintf('nMPPT(%%): %-12.2f', res_2(2)), ...
    sprintf('nMPPT(%%): %-12.2f', res_3(2)), ...
    sprintf('%-12.2f', res_total(2)));

% Linha Erro
fprintf('%-30s | %-30s | %-30s | %-30s\n', ...
    sprintf('Erro(%%): %-13.2f', res_1(3)), ...
    sprintf('Erro(%%): %-13.2f', res_2(3)), ...
    sprintf('Erro(%%): %-13.2f', res_3(3)), ...
    sprintf('%-12.2f', res_total(3)));

% Linha Oscilação
fprintf('%-30s | %-30s | %-30s | %-30s\n', ...
    sprintf('Oscilação: %-10.4f', oscilacao1), ...
    sprintf('Oscilação: %-10.4f', oscilacao2), ...
    sprintf('Oscilação: %-10.4f', oscilacao3), ...
    '');

% Linha Tempo de Convergência
fprintf('%-30s | %-30s | %-30s | %-30s\n', ...
    sprintf('T.Conv(s): %-10.4f', t_conv1-0), ...
    sprintf('T.Conv(s): %-10.4f', t_conv2-1), ...
    sprintf('T.Conv(s): %-10.4f', t_conv3-2), ...
    '');

fprintf('---------------------------------------------------------------------------------------------------------------\n');
