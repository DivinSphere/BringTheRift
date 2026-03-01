
teclas(1); 

if (!pausado) {if (TC_PAUSE) {pausado = true;instance_deactivate_all(true) audio_play_sound(snd_pause_comeca,0,0,global.vol_sfx)} }


else {
    var tamanho = array_length(opcoes)

    if (TC_CIM){selecionado-- audio_play_sound(snd_menu,0,0,global.vol_sfx) }
    if (TC_BAI){selecionado++ audio_play_sound(snd_menu,0,0,global.vol_sfx) }
    selecionado = (selecionado + tamanho) % tamanho

    if (TC_PW1) {audio_play_sound(snd_pause_termina,0,0,global.vol_sfx) pausado = false selecionado = 0 instance_activate_all()}

    if (TC_PW2 or TC_PAUSE) {
        switch(opcoes[selecionado]) {
            case "Continuar":
				audio_play_sound(snd_pause_termina,0,0,global.vol_sfx) 
                pausado = false
                instance_activate_all()
                break
                
            case "Reiniciar": 
                instance_activate_all()
                room_restart()
				audio_play_sound(snd_menu_ok,0,0,global.vol_sfx) 
                break
				
            case "Pular Batalha": 
				global.lutas++
				
				if global.batalha_fundo>0
					audio_stop_sound(global.batalha_fundo)
					
				audio_play_sound(snd_menu_ok,0,0,global.vol_sfx) 
                room=rm_dialogo
                break
				
            case "Começar do zero":
				audio_stop_all()
				audio_play_sound(snd_menu_ok,0,0,global.vol_sfx) 
                instance_activate_all()
				global.qtd_jogadores = 1;
				global.tempo_segundos = 0
				global.tempo_minutos = 0
				global.vidas = 3
				global.lutas = 1
                room_restart();
                break
                
            case "Sair":
				audio_stop_all()
				audio_play_sound(snd_menu_ok,0,0,global.vol_sfx) 
                instance_activate_all()
                room_goto(rm_inicial)
                break
        }
    }
    
    for (var i = 0; i < tamanho; i++) {
        var alvo_escala = (i == selecionado) ? 1.25 : 1.0
        opcoes_escala[i] = lerp(opcoes_escala[i], alvo_escala, 0.2)
    }
}