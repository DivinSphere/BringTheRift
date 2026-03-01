var xx = floor((x - tabuleiro.x) / 32)
var yy = floor((y - tabuleiro.y) / 32) + 2

if (xx < 0) xx = 0
if (xx >= tabuleiro.colunas) xx = tabuleiro.colunas - 1
if (yy < 0) yy = 0

var colidiu = false

if (yy + 1 >= tabuleiro.linhas) {
    colidiu = true
} else {
    if (yy + 1 >= 0 and xx >= 0) {
        if (tabuleiro.tabuleiro[yy + 1][xx] != 0) {
            colidiu = true
        }
    }
}

if (colidiu) {
    bateu = true

	tabuleiro.pecas_jogadas++
	
	if (room == rm_jogo_infinito) {
	    var divisor = -1

	    if (global.poderes == 1 && global.rift == 0) divisor = 6
	    else if (global.poderes == 0 && global.rift == 1) divisor = 7
	    else if (global.poderes == 1 && global.rift == 1) divisor = 5

	    if (divisor != -1 && tabuleiro.pecas_jogadas >= 60) {divisor -= 1}
		if (divisor != -1 && tabuleiro.pecas_jogadas >= 100) {divisor -= 1}

	    if (divisor != -1 && tabuleiro.pecas_jogadas mod divisor == 0) {
	        with(tabuleiro) tabuleiro = subir_tabuleiro(tabuleiro, 1, 1)
	        instance_create_depth(x, y, depth, obj_terremoto);
	    }
	}
	
	audio_play_sound(snd_peca_fixou,0,0,global.vol_sfx*0.7)
	
	if tabuleiro.jogador>0 and global.poderes
		tabuleiro.pow+=0.5
	    
	
	destruir_blocos(tabuleiro)

	if (!tabuleiro.game_over) {
	    if (!tabuleiro.rift_ativa) {
	        tabuleiro.rift+=2
	        if (tabuleiro.rift >= 30) {
				tabuleiro.pow+=10
	            tabuleiro.rift_ativa = true
				audio_play_sound(snd_rift,0,0,global.vol_sfx)
				instance_create_depth(x,y,depth,obj_terremoto)
	            with (tabuleiro) {
					rifts_ativados++
					instance_create_depth(x,y,-100,obj_eff_transicao).tipo=1
	                alarm[0] = 60
					destruir_denovo=true
					
					if personagem_info[4] == 9{
						voltar=true
						do
						personagem_info[4]=irandom_range(1,sprite_get_number(spr_retratos)-4)
						until
						personagem_info[4] != 9
					}
					
					

					
						if personagem_info[4]==1{
							pecas=[]
							tabuleiro=inverter_tabuleiro_y(tabuleiro)
							nova_peca()
						}
						
						if personagem_info[4]==6{
							pecas=[]
							nova_peca()
						}
						
						if (personagem_info[4] == 2) {

							var rival = noone;
    
							with (obj_tabuleiro) {
							    if (id != other.id) {
							        rival = id;
							    }
							}
    
							if (instance_exists(rival)) {
								with(rival){tabuleiro = converter_blocos(tabuleiro, 3, 7)}
							}
						}


						//Joga gelo
						if (personagem_info[4] == 4) {

							var rival = noone
    
							with (obj_tabuleiro) {
							    if (id != other.id) {
							        rival = id
							    }
							}
    
							if (instance_exists(rival)) {
								with(rival){
									tabuleiro = converter_blocos(tabuleiro, 4, 8)
								}
						    
							}
						}
					
			
						if (personagem_info[4] == 8) {destruir_topo(tabuleiro)}
		
		
						if personagem_info[4]==5{tabuleiro=converter_blocos(tabuleiro, 5, 9)  audio_play_sound(snd_bloco_bolha,0,0,global.vol_sfx)}

						if personagem_info[4]==7{tabuleiro=converter_cor(tabuleiro, 5, 11)}


						if personagem_info[4]==6{tabuleiro=converter_blocos(tabuleiro, 2, 10)}
						
						if personagem_info[4]==3{tabuleiro=embaralhar_tabuleiro(tabuleiro)}
						
						
						if voltar==true{
							voltar=false
							personagem_info[4]=9
						}
						
	
	            }
				
	        }
	    } else {
	        tabuleiro.rift -= 5 / global.rift_duracao;
	        if (tabuleiro.rift <= 0) {
				
				instance_create_depth(x,y,depth,obj_terremoto)
	            with (tabuleiro) {
	                rift_ativa = false
					audio_play_sound(snd_rift,0,0,global.vol_sfx)
					instance_create_depth(x,y,-100,obj_eff_transicao).tipo=2
	                alarm[0] = 60
					destruir_denovo=true
					
					if personagem_info[4] == 9{
						voltar=true
						do
						personagem_info[4]=irandom_range(1,sprite_get_number(spr_retratos)-4)
						until
						personagem_info[4] != 9
					}
					
					
					if personagem_info[4]==1 and rift_ativa{
						pecas=[]
						tabuleiro=inverter_tabuleiro_y(tabuleiro)
						nova_peca()
						
					}
					
					if personagem_info[4]==6{
						pecas=[]
						nova_peca()
					}
						
						
					if (personagem_info[4] == 2 and rift_ativa) {

						var rival = noone
    
						with (obj_tabuleiro) {
						    if (id != other.id) {
						        rival = id
						    }
						}
    
						if (instance_exists(rival)) {
							with(rival){
								tabuleiro = converter_blocos(tabuleiro, 3, 7)
							}
						    
						}
					}
					
					if personagem_info[4]==5{tabuleiro=converter_blocos(tabuleiro, 5, 9)  audio_play_sound(snd_bloco_bolha,0,0,global.vol_sfx)}
						
					if (personagem_info[4] == 4 and rift_ativa) {

						var rival = noone
    
						with (obj_tabuleiro) {
						    if (id != other.id) {
						        rival = id
						    }
						}
    
						if (instance_exists(rival)) {
							with(rival){
								tabuleiro = converter_blocos(tabuleiro, 4, 8)
							}
						    
						}
					}
					
					if personagem_info[4]==7{tabuleiro=converter_cor(tabuleiro, 5, 11)}
					
					if personagem_info[4]==6{tabuleiro=converter_blocos(tabuleiro, 2, 10)}
						
					if (personagem_info[4] == 8) {destruir_topo(tabuleiro)}
		
					if personagem_info[4]==3 and rift_ativa{tabuleiro=embaralhar_tabuleiro(tabuleiro)}					
						
					if voltar==true{
						voltar=false
						personagem_info[4]=9
					}
						
						
	            }
				
	        }
	    }
	}



	instance_create_depth(x, y, depth - 10, obj_destruir_sumindo)
	instance_create_depth(x, y+32, depth - 10, obj_destruir_sumindo)
	instance_create_depth(x, y+64, depth - 10, obj_destruir_sumindo)


    instance_destroy()
} else {
    bateu = false
}