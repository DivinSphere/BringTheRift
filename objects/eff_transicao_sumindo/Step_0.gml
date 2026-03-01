progresso += velocidade_onda

var tempo_limite = (coluna_meio * atraso_base) + 20;

if (progresso > tempo_limite) {instance_destroy()}

