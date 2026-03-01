depth = -1000

audio_play_sound(snd_transicao,0,0,global.vol_sfx)
tamanho_grid = 30
colunas = ceil(room_width / tamanho_grid)
linhas = ceil(room_height / tamanho_grid)

coluna_meio = colunas / 2

progresso = 0
velocidade_onda = 1
atraso_base = 1

for (var i = 0; i < colunas; i++) {
    for (var j = 0; j < linhas; j++) {
        caos[i][j] = random_range(0, 8)
    }
}