function teclas(jogador = 1) {
    var pads = []
    for (var i = 0; i < 12; i++) {
        if (gamepad_is_connected(i)) {
            array_push(pads, i)
        }
    }
    
    var pad_id = -1;
    if (jogador == 1 && array_length(pads) >= 1) pad_id = pads[0]
    if (jogador == 2 && array_length(pads) >= 2) pad_id = pads[1]

    if (jogador == 1) {
        TC_CIM = keyboard_check_pressed(ord("W"))
        TC_BAI = keyboard_check_pressed(ord("S"))
        TC_ESQ = keyboard_check_pressed(ord("A"))
        TC_DIR = keyboard_check_pressed(ord("D"))
        TC_PW1 = keyboard_check_pressed(ord("Q"))
        TC_PW2 = keyboard_check_pressed(ord("E"))
        
        if (room == rm_inicial)
            TC_PW1 = keyboard_check_pressed(ord("Q")) || keyboard_check_pressed(vk_escape)

        if (pad_id != -1) {
            var is_playing = ((room == rm_jogo or room=rm_jogo_infinito) && instance_exists(obj_pause) && !obj_pause.pausado)
            
            if (is_playing) {
                TC_CIM |= gamepad_button_check_pressed(pad_id, gp_padu) || gamepad_button_check_pressed(pad_id, gp_face3) || gamepad_button_check_pressed(pad_id, gp_face4)
                TC_BAI |= gamepad_button_check_pressed(pad_id, gp_padd) || gamepad_button_check_pressed(pad_id, gp_face3) || gamepad_button_check_pressed(pad_id, gp_face4)
            } else {
                TC_CIM |= gamepad_button_check_pressed(pad_id, gp_padu)
                TC_BAI |= gamepad_button_check_pressed(pad_id, gp_padd)
            }
            
            TC_ESQ |= gamepad_button_check_pressed(pad_id, gp_padl)
            TC_DIR |= gamepad_button_check_pressed(pad_id, gp_padr)
            TC_PW1 |= (gamepad_button_check_pressed(pad_id, gp_face2)||gamepad_button_check_pressed(pad_id, gp_shoulderl))
            TC_PW2 |= (gamepad_button_check_pressed(pad_id, gp_face1)||gamepad_button_check_pressed(pad_id, gp_shoulderr))
        }

        if (pad_id != -1) {
            var desc = string_upper(gamepad_get_description(pad_id))
            var is_ps = (string_pos("PS4", desc) > 0 || string_pos("PLAYSTATION", desc) > 0 || string_pos("SONY", desc) > 0)
            
            TC_SETAS_TXT = "[D-PAD]";
            TC_PAUSE_LETRA = "[START]"
            
            if (room == rm_jogo or room=rm_jogo_infinito) {
                TC_PW1_LETRA = is_ps ? "O" : "B";
                TC_PW2_LETRA = is_ps ? "X" : "A";
            } else if (room == rm_ajuda) {
                TC_PW1_LETRA = is_ps ? "[O] / L1" : "[B]";
                TC_PW2_LETRA = is_ps ? "[X] / R1" : "[A]";
            } else {
                TC_PW1_LETRA = is_ps ? "[O]" : "[B]";
                TC_PW2_LETRA = is_ps ? "[X]" : "[A]";
            }
        } else {
            TC_SETAS_TXT = "WASD";
            TC_PW1_LETRA = "Q";
            TC_PW2_LETRA = "E";
            TC_PAUSE_LETRA = "ENTER"
        }

        TC_PAUSE = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_escape)
        if (pad_id != -1) TC_PAUSE |= gamepad_button_check_pressed(pad_id, gp_start)

        TC_CIM_LOOP = keyboard_check(ord("W")) || (pad_id != -1 ? gamepad_button_check(pad_id, gp_padu) : 0)
        TC_BAI_LOOP = keyboard_check(ord("S")) || (pad_id != -1 ? gamepad_button_check(pad_id, gp_padd) : 0)
        TC_ESQ_LOOP = keyboard_check(ord("A")) || (pad_id != -1 ? gamepad_button_check(pad_id, gp_padl) : 0)
        TC_DIR_LOOP = keyboard_check(ord("D")) || (pad_id != -1 ? gamepad_button_check(pad_id, gp_padr) : 0)
		TC_PW1_LOOP = keyboard_check(ord("Q")) || (pad_id != -1 ? gamepad_button_check(pad_id, gp_face2) : 0)
    }

    if (jogador == 2) {
        TC_CIM = keyboard_check_pressed(ord("I"))
        TC_BAI = keyboard_check_pressed(ord("K"))
        TC_ESQ = keyboard_check_pressed(ord("J"))
        TC_DIR = keyboard_check_pressed(ord("L"))
        TC_PW1 = (keyboard_check_pressed(ord("U"))||gamepad_button_check_pressed(pad_id, gp_shoulderl))
        TC_PW2 = (keyboard_check_pressed(ord("O"))||gamepad_button_check_pressed(pad_id, gp_shoulderr))

        if (pad_id != -1) {
            var is_playing = ((room == rm_jogo or room=rm_jogo_infinito) && instance_exists(obj_pause) && !obj_pause.pausado)
            if (is_playing) {
                TC_CIM |= gamepad_button_check_pressed(pad_id, gp_padu) || gamepad_button_check_pressed(pad_id, gp_face3)|| gamepad_button_check_pressed(pad_id, gp_face4)
                TC_BAI |= gamepad_button_check_pressed(pad_id, gp_padd) || gamepad_button_check_pressed(pad_id, gp_face3)|| gamepad_button_check_pressed(pad_id, gp_face4)
            } else {
                TC_CIM |= gamepad_button_check_pressed(pad_id, gp_padu)
                TC_BAI |= gamepad_button_check_pressed(pad_id, gp_padd)
            }
            TC_ESQ |= gamepad_button_check_pressed(pad_id, gp_padl)
            TC_DIR |= gamepad_button_check_pressed(pad_id, gp_padr)
            TC_PW1 |= gamepad_button_check_pressed(pad_id, gp_face2)
            TC_PW2 |= gamepad_button_check_pressed(pad_id, gp_face1)
            
            TC_SETAS_TXT = "[D-PAD]";
            TC_PAUSE_LETRA = "[START]";
            
            var desc = string_upper(gamepad_get_description(pad_id))
            var is_ps = (string_pos("PS4", desc) > 0 || string_pos("PLAYSTATION", desc) > 0)
            
            if (room == rm_jogo or room=rm_jogo_infinito) {
                TC_PW1_LETRA = is_ps ? "O" : "B";
                TC_PW2_LETRA = is_ps ? "X" : "A";
            } else if (room == rm_ajuda) {
                TC_PW1_LETRA = is_ps ? "[O] / L1" : "[B]";
                TC_PW2_LETRA = is_ps ? "[X] / R1" : "[A]";
            } else {
                TC_PW1_LETRA = is_ps ? "[O]" : "[B]";
                TC_PW2_LETRA = is_ps ? "[X]" : "[A]";
            }
        } else {
            TC_SETAS_TXT = "IJKL";
            TC_PW1_LETRA = "U";
            TC_PW2_LETRA = "O";
            TC_PAUSE_LETRA = "ENTER";
        }

        TC_PAUSE = keyboard_check_pressed(vk_enter)
        if (pad_id != -1) TC_PAUSE |= gamepad_button_check_pressed(pad_id, gp_start)

        TC_CIM_LOOP = keyboard_check(ord("I")) || (pad_id != -1 ? gamepad_button_check(pad_id, gp_padu) : 0)
        TC_BAI_LOOP = keyboard_check(ord("K")) || (pad_id != -1 ? gamepad_button_check(pad_id, gp_padd) : 0)
        TC_ESQ_LOOP = keyboard_check(ord("J")) || (pad_id != -1 ? gamepad_button_check(pad_id, gp_padl) : 0)
        TC_DIR_LOOP = keyboard_check(ord("L")) || (pad_id != -1 ? gamepad_button_check(pad_id, gp_padr) : 0)
		TC_PW1_LOOP = keyboard_check(ord("Q")) || (pad_id != -1 ? gamepad_button_check(pad_id, gp_face2) : 0)
    }
}




function personagens(perso, so_retorna=false) {
    var nome_local = "ALEATÓRIO";
    var cor_local = 1;
    var cores = ["Aleatório","Vermelho", "Azul", "Verde", "Amarelo", "Roxo", "Rosa"];
    var cor_nome_local = cores[0];
    var rift_local = "\n\nSem efeitos adicionais";

    switch (perso) {
        case 1:
            nome_local = "RAIMUNDO";
            cor_local = 1;
            cor_nome_local = cores[cor_local];
            rift_local = "\n\nTransição: Inverte o tabuleiro\n\nPeça: Peças possuem 2 cores iguais\n\nAtacar: Utiliza blocos sólidos";
            break;
        case 2:
            nome_local = "BEEP-BOPI";
            cor_local = 3;
            cor_nome_local = cores[cor_local];
            rift_local = "\n\nTransição: Adiciona 3 blocos sólidos ao rival\n\nAtacar: Adiciona 1 bloco sólido ao rival e destroi a peça";
            break;
        case 3:
            nome_local = "IRIS";
            cor_local = 6;
            cor_nome_local = cores[cor_local];
            rift_local = "\n\nTransição: Troca a posição dos seus blocos\n\nSuporte: Troca a posição dos seus blocos e destroi sua peça atual";
            break;
        case 4:
            nome_local = "FROSTY";
            cor_local = 2;
            cor_nome_local = cores[cor_local];
            rift_local = "\n\nTransição: Adiciona 4 blocos gelados ao rival\n\nAtacar: Adiciona 2 blocos gelados ao rival e destroi a peça dele";
            break;
        case 5:
            nome_local = "BUBBLE";
            cor_local = 2;
            cor_nome_local = cores[cor_local];
            rift_local = "\n\nTransição: Adiciona 5 bolhas ao seu tabuleiro\n\nSuporte: Adiciona 2 bolhas ao seu tabuleiro e destroi sua peça atual";
            break;
			
        case 6:
            nome_local = "K-BUM";
            cor_local = 4;
            cor_nome_local = cores[cor_local];
            rift_local = "\n\nTransição: Adiciona 2 bombas ao seu tabuleiro\n\nPeça: Peças tem 50% de chance de terem uma bomba";
            break;

        case 7:
            nome_local = "SHADE";
            cor_local = 5;
            cor_nome_local = cores[cor_local];
            rift_local = "\n\nTransição: Destroi todos os blocos roxos\n\nPassiva: Esconde a próxima peça do adversário";
            break;
			
        case 8:
            nome_local = "LISA";
            cor_local = 3;
            cor_nome_local = cores[cor_local];
            rift_local = "\n\nTransição: Destroi 5 blocos da coluna mais alta\n\nSuporte: Destroi 2 blocos da coluna mais alta e sua peça atual";
            break;	
			
        case 9:
            nome_local = "VORATH";
            cor_local = 4;
            cor_nome_local = cores[cor_local];
            rift_local = "\n\nTransição, Suporte e Ataque: Utiliza aleatoriamente efeitos de outros Rifters";
            break;	
    }

    if (!so_retorna) {
        nome = nome_local;
        cor = cor_local;
        cor_nome = cor_nome_local;
        rift = rift_local;
    }

    return [nome_local, cor_local, cor_nome_local, rift_local,perso];
}

function destruir_peca(recalcular=false){
	


for (var i = 0; i < 12; i++)
{
    for (var j = 0; j < 3; j++)
    {
        var obj2 = instance_create_depth(x + 16, y + 16 + j * 32, depth - 50, obj_particula)
        obj2.image_index = irandom_range(1, 6)
        obj2.tabuleiro = tabuleiro;
    }
}
	
	
if (recalcular == true) {
    if (instance_exists(tabuleiro)) {
        tabuleiro.destruir_denovo = true;
    } 
    else if (variable_instance_exists(id, "destruir_denovo")) {
        destruir_denovo = true;
    }
}

if (instance_exists(tabuleiro)) {
    tabuleiro.peca = 0;
}

instance_destroy()





}