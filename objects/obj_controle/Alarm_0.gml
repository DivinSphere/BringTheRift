




with(obj_tabuleiro){
	
	
	if room=rm_jogo_infinito{
		

	with(obj_tabuleiro){
    if (placar > global.infinito_score[global.submodo_infinito]) {
        audio_play_sound(snd_vitoria_recorde,0,0,global.vol_sfx)
		global.novo_placar=true
        global.infinito_score[global.submodo_infinito] = placar
        global.infinito_min[global.submodo_infinito] = 	global.tempo_minutos
        global.infinito_seg[global.submodo_infinito] = global.tempo_segundos
		
        ini_open("save.ini")
        ini_write_real("Highscores", "score_" + string(global.submodo_infinito), placar)
        ini_write_real("Highscores", "min_" + string(global.submodo_infinito), global.tempo_minutos)
        ini_write_real("Highscores", "seg_" + string(global.submodo_infinito), global.tempo_segundos)
        ini_close()
    }
	}
	
	
	}

	if game_over
		instance_create_depth(x,y,-100,obj_eff_campo_escurecendo).tipo=1
	else
		instance_create_depth(x,y,-100,obj_eff_campo_escurecendo).tipo=2
}