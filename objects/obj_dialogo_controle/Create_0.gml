

personagens_config = array_create(10, [snd_voz_1, 1.0])


personagens_config[0] = [snd_voz_1, 1]			//Outros
personagens_config[1] = [snd_voz_1, 1.2]		//Raimundo
personagens_config[2] = [snd_voz_1, 2]			//Beep Bopi
personagens_config[3] = [snd_voz_1, 1.0]		//Iris
personagens_config[4] = [snd_voz_1, 1.5]		//Frosty
personagens_config[5] = [snd_voz_1, 0.7]		//Bubble
personagens_config[6] = [snd_voz_1, 1.8]		//K-Bum
personagens_config[7] = [snd_voz_1, 1.5]		//Shade
personagens_config[8] = [snd_voz_1, 1.5]		//Lisa
personagens_config[9] = [snd_voz_1, 3]			//Vorath




draw_set_valign(fa_top)

tempo_pressionado = 0


dialogos=[]

foto_1 = sprite_get_number(spr_retratos)-2 
foto_2 = sprite_get_number(spr_retratos)-2

nomes_1 = ""
nomes_2 = ""

Scr_dialogos()


voz=0


if global.lutas == 1 {
    audio_stop_all()
    var som = -1
    switch (global.personagem_1) {
        case 1: som = snd_tema_Raimundo; break
		case 2: som = snd_tema_BeepBopi; break
        case 3: som = snd_tema_Iris; break
        case 4: som = snd_tema_Frosty; break
		case 5: som = snd_tema_Bubble; break
        case 6: som = snd_tema_Kbum; break
        case 7: som = snd_tema_Shade; break
        case 8: som = snd_tema_Lisa; break
        case 9: som = snd_tema_Vorath; break
		
    }
	
if global.capitulo==10{
som=snd_tema_Vorath2
}

if global.capitulo==11{
som=snd_tema_praia
}


    if som != -1 global.dialogo_fundo = audio_play_sound(som, 0, 1, global.vol_sfx)
}




audio_sound_gain(global.dialogo_fundo,0,0)
audio_sound_gain(global.dialogo_fundo,global.vol_sfx*0.8,500)







teclas()

if (foto_1>0 and foto_1!=sprite_get_number(spr_retratos)-2) {
	nomes_1 = personagens(foto_1)[0]
} 
if (foto_2>0 and foto_1!=sprite_get_number(spr_retratos)-2) {
	nomes_2 = personagens(foto_2)[0]
}


dialogo_index = 0

digitando = false
velocidade = 1

texto_1 = ""
texto_2 = ""

texto_completo = ""
texto_digitado = ""
texto_pos = 0



pessoa=1


fade_1 = 0
fade_2 = 0

acabou = false


function iniciar_linha() {
    if (dialogo_index >= array_length(dialogos)) {
        acabou = true
        return
    }

    var linha  = dialogos[dialogo_index]
		pessoa = linha[0]
    var foto   = linha[1]
    var texto  = linha[2]



    if (string_length(texto) > 0) {
        var ultimo_char = string_char_at(texto, string_length(texto))
        if (ultimo_char != "." && ultimo_char != "!" && ultimo_char != "?" && ultimo_char != ",") {
            texto += "."
        }
    }
	
	
    texto_completo = texto
    texto_digitado = ""
    texto_pos = 0

    digitando = true
	
    if (foto == -1) {
        if (pessoa == 1) { 
            foto_1 = sprite_get_number(spr_retratos) - 2
            nomes_1 = ""
            fade_1 = 1
        } else { 
            foto_2 = sprite_get_number(spr_retratos) - 2
            nomes_2 = ""
            fade_2 = 1
        }
        return
    }

    
    if (pessoa == 1) {
        if (foto_1 != foto) { foto_1 = foto; fade_1 = 1}
    } else {
        if (foto_2 != foto) { foto_2 = foto; fade_2 = 1}
    }
}


iniciar_linha()