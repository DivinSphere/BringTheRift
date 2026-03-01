teclas(1);

// Debug
if (global.debug) {
    if (keyboard_check_pressed(ord("6"))) { global.lutas++; room = rm_dialogo }
    if (keyboard_check_pressed(ord("7"))) { global.lutas = -1; room = rm_historia_final }
}

// Pulo com PW1
if (TC_PW1_LOOP and !instance_exists(eff_transicao_sumindo)) {
    tempo_pressionado += 1
    if (tempo_pressionado >= 40) { 
        acabou = true;
        tempo_pressionado = 0
    }
} else {
    tempo_pressionado = 0
}

if (acabou) {
    if (global.lutas == -1) {
        room_goto(rm_historia_final)
    } else {
        if (global.historia_sem_luta) {
            global.lutas++
            room = rm_dialogo
        } else {
            room_goto(rm_jogo)
        }
    }
}

if (digitando) {
    texto_pos += velocidade;
    
    var linha_atual = dialogos[dialogo_index];
    var char_id = linha_atual[1];
    
    if (char_id < array_length(personagens_config)) {
		if char_id<0
			char_id=0
        var cfg = personagens_config[char_id];
        var som_char = cfg[0];
        var pitch_char = cfg[1];

        if (voz == 0 || !audio_is_playing(voz)) {
            voz = audio_play_sound(som_char, 1, false,global.vol_sfx*1.2);
            audio_sound_pitch(voz, pitch_char);
        }
    }
    
    if (texto_pos >= string_length(texto_completo)) {
        texto_pos = string_length(texto_completo)
        digitando = false
        if (audio_is_playing(voz)) audio_stop_sound(voz);
    }

    texto_digitado = string_copy(texto_completo, 1, texto_pos)

    var pessoa = linha_atual[0]

    if (pessoa == 1) {
        texto_1 = texto_digitado;
        nomes_1 = personagens(linha_atual[1])[0]
        if (foto_1 == sprite_get_number(spr_retratos) - 2) nomes_1 = ""
    } else {
        texto_2 = texto_digitado;
        nomes_2 = personagens(linha_atual[1])[0];
        if (foto_2 == sprite_get_number(spr_retratos) - 2) nomes_2 = ""
    }
}

if (fade_1 > 0) fade_1 -= 0.1
if (fade_2 > 0) fade_2 -= 0.1

if (TC_PW2 and !instance_exists(eff_transicao_sumindo)) {
    if (digitando) {
        texto_pos = string_length(texto_completo)
        texto_digitado = texto_completo

        if (voz > 0 && audio_is_playing(voz)) {
            audio_stop_sound(voz);
        }
    
        var linha = dialogos[dialogo_index]
        if (linha[0] == 1) texto_1 = texto_completo
        else texto_2 = texto_completo

        digitando = false
    } else {
        dialogo_index++
        iniciar_linha()
    }
}