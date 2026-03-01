progresso += velocidade_onda

var tempo_limite = (coluna_meio * atraso_base) + 30

if (progresso > tempo_limite) {
    if (!finalizou) {
        finalizou = true
        game_end()
    }
}