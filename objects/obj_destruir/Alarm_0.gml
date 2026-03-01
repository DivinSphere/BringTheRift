


var alvo_tabuleiro = noone;

if (x < room_width/2) {
    if (cor == global.personagem_1_info[1]) {
        alvo_tabuleiro = obj_tabuleiro
    }
} else {
    if (cor == global.personagem_2_info[1]) {
        alvo_tabuleiro = obj_tabuleiro
    }
}

if (instance_exists(alvo_tabuleiro)) {
    with (alvo_tabuleiro) {
        rift += 1;
    }
}