
teclas();

if !instance_exists(eff_transicao_sumindo)
if (TC_PW1 or TC_PW2 or TC_PAUSE) {
    room_goto(rm_inicial);
}

if (TC_CIM or TC_ESQ){scroll_linha-- audio_play_sound(snd_menu,0,0,global.vol_sfx)}
if (TC_BAI or TC_DIR){scroll_linha++ audio_play_sound(snd_menu,0,0,global.vol_sfx)}

var total_linhas = array_length(linhas_array);
scroll_linha = clamp(scroll_linha, 0, max(0, total_linhas - max_linhas_tela));