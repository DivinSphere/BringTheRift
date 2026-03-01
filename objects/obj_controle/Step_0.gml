
var altura_maxima = 0
with obj_tabuleiro {
for (var i = 0; i < array_length(alturas); i++)
if alturas[i] > altura_maxima altura_maxima = alturas[i]
}


var pitch_alvo = 1.0


if altura_maxima >= 11 pitch_alvo = 1.2
else if altura_maxima >= 9 pitch_alvo = 1.1
else if altura_maxima >= 7 pitch_alvo = 1.04
if audio_is_playing(global.batalha_fundo) audio_sound_pitch(global.batalha_fundo, pitch_alvo)





if room==rm_jogo{
var inst1 = instance_find(obj_tabuleiro, 0);
var inst2 = instance_find(obj_tabuleiro, 1);


inst1.coroa = (inst1.placar > inst2.placar and global.finalizado==false);
inst2.coroa = (inst2.placar > inst1.placar and global.finalizado==false);
}



if (keyboard_check_pressed(vk_delete) or keyboard_check_pressed(vk_backspace)) and global.debug == true {
    file_delete("save.ini");
    game_restart();
}


var total = sprite_get_number(spr_retratos) - 4;
var n_personagens = total + 1

if (room == rm_personagens) {
    
    if (global.qtd_jogadores == 1 || global.modo == "historia" || global.modo == "arcade") {
        teclas(1);

        if (!global.personagem_1_ok) {
            if (TC_ESQ) { global.personagem_1 = (global.personagem_1 - 1 + n_personagens) % n_personagens; blink_j1 = 1; audio_play_sound(snd_menu,0,0,global.vol_sfx)}
            if (TC_DIR) { global.personagem_1 = (global.personagem_1 + 1) % n_personagens; blink_j1 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}
            if (TC_CIM) { global.personagem_1 = (global.personagem_1 - 5 + n_personagens) % n_personagens; blink_j1 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}
            if (TC_BAI) { global.personagem_1 = (global.personagem_1 + 5) % n_personagens; blink_j1 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}

            if (TC_PW2) {
				 audio_play_sound(snd_menu_ok,0,0,global.vol_sfx)
                global.personagem_1_ok = true;
                with (obj_foto_personagem) if (perso == global.personagem_1) blink_j1 = true;
                if ((global.modo == "historia" or global.modo == "arcade") && alarm[1] <= 0) alarm[3] = 30;
            }
        }
        else {
            if (global.modo != "historia" and global.modo != "arcade") {
                if (!global.personagem_2_ok) {
                    if (TC_ESQ) { global.personagem_2 = (global.personagem_2 - 1 + n_personagens) % n_personagens; blink_j2 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}
                    if (TC_DIR) { global.personagem_2 = (global.personagem_2 + 1) % n_personagens; blink_j2 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}
                    if (TC_CIM) { global.personagem_2 = (global.personagem_2 - 5 + n_personagens) % n_personagens; blink_j2 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}
                    if (TC_BAI) { global.personagem_2 = (global.personagem_2 + 5) % n_personagens; blink_j2 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}

                    if (TC_PW2) {
						 audio_play_sound(snd_menu_ok,0,0,global.vol_sfx)
                        global.personagem_2_ok = true;
                        with (obj_foto_personagem) if (perso == global.personagem_2) blink_j2 = true;
                    }
                }
            }
        }

        if (TC_PW1 or keyboard_check_direct(vk_escape)) {
            if (global.personagem_2_ok) {
                global.personagem_2_ok = false;
				audio_play_sound(snd_menu,0,0,global.vol_sfx)
                with (obj_foto_personagem) if (perso == global.personagem_2) zerar_j2();
            }
            else if (global.personagem_1_ok) {
                global.personagem_1_ok = false;
				audio_play_sound(snd_menu,0,0,global.vol_sfx)
                with (obj_foto_personagem) if (perso == global.personagem_1) zerar_j1();
            }
            else room = rm_inicial;
        }

        if (global.modo != "historia" and global.modo != "arcade") {
            if (global.personagem_1_ok && global.personagem_2_ok && alarm[1] <= 0) alarm[1] = 30;
        }
    } 
    
    else if (global.qtd_jogadores == 2) {
        teclas(1);
        if (!global.personagem_1_ok) {
            if (TC_ESQ) { global.personagem_1 = (global.personagem_1 - 1 + n_personagens) % n_personagens; blink_j1 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}
            if (TC_DIR) { global.personagem_1 = (global.personagem_1 + 1) % n_personagens; blink_j1 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}
            if (TC_CIM) { global.personagem_1 = (global.personagem_1 - 5 + n_personagens) % n_personagens; blink_j1 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}
            if (TC_BAI) { global.personagem_1 = (global.personagem_1 + 5) % n_personagens; blink_j1 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}

            if (TC_PW2) {
				 audio_play_sound(snd_menu_ok,0,0,global.vol_sfx)
                global.personagem_1_ok = true;
                with (obj_foto_personagem) if (perso == global.personagem_1) blink_j1 = true;
            }
        }
        if (TC_PW1 or keyboard_check_direct(vk_escape)) {
            if (global.personagem_1_ok) {
                global.personagem_1_ok = false;
				audio_play_sound(snd_menu,0,0,global.vol_sfx)
                with (obj_foto_personagem) if (perso == global.personagem_1) zerar_j1();
            } else room = rm_inicial;
        }

        teclas(2);
        if (!global.personagem_2_ok) {
            if (TC_ESQ) { global.personagem_2 = (global.personagem_2 - 1 + n_personagens) % n_personagens; blink_j2 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}
            if (TC_DIR) { global.personagem_2 = (global.personagem_2 + 1) % n_personagens; blink_j2 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}
            if (TC_CIM) { global.personagem_2 = (global.personagem_2 - 5 + n_personagens) % n_personagens; blink_j2 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}
            if (TC_BAI) { global.personagem_2 = (global.personagem_2 + 5) % n_personagens; blink_j2 = 1;  audio_play_sound(snd_menu,0,0,global.vol_sfx)}

            if (TC_PW2) {
                global.personagem_2_ok = true;
				 audio_play_sound(snd_menu_ok,0,0,global.vol_sfx)
                with (obj_foto_personagem) if (perso == global.personagem_2) blink_j2 = true;
            }
        }
        if (TC_PW1) {
            if (global.personagem_2_ok) {
                global.personagem_2_ok = false;
				audio_play_sound(snd_menu,0,0,global.vol_sfx)
                with (obj_foto_personagem) if (perso == global.personagem_2) zerar_j2();
            }
        }

        if (global.personagem_1_ok && global.personagem_2_ok && alarm[1] <= 0) alarm[1] = 30;
    }
}

if (global.debug && keyboard_check_pressed(ord("R"))) game_restart();
if (keyboard_check_pressed(vk_f4)) window_set_fullscreen(!window_get_fullscreen());

if (room == rm_personagens) {
    blink_j1 -= 0.1;
    blink_j2 -= 0.1;
}