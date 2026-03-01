




if rift_ativa and global.finalizado==true{
	rift_ativa=false
	instance_create_depth(x,y,-100,obj_eff_transicao).tipo=2
	
}




tamanho=32


if global.debug{
	if keyboard_check_pressed(vk_control)ia_fadiga-=0.005
	
if keyboard_check(ord("F"))pecas_jogadas++
if keyboard_check_pressed(ord("3"))rift_ativa=!rift_ativa
if keyboard_check_pressed(ord("4"))tabuleiro=inverter_tabuleiro_y(tabuleiro)
if keyboard_check_pressed(ord("5"))tabuleiro=embaralhar_tabuleiro(tabuleiro)
if keyboard_check_pressed(ord("6")) and global.modo=="historia"{
	
global.lutas++
room=rm_dialogo
	
}

if keyboard_check_pressed(ord("7")) and x>room_width/2{
	
game_over=true
alarm[5]=true
obj_controle.alarm[0]=70
instance_create_depth(x,y,depth,obj_terremoto)
global.finalizado=true

}



if keyboard_check_pressed(ord("C"))tabuleiro=subir_tabuleiro(tabuleiro,1)
if keyboard_check_pressed(ord("V"))tabuleiro=subir_tabuleiro(tabuleiro,1,1)
if keyboard_check_pressed(ord("B")) and jogador!=1 tabuleiro=subir_tabuleiro(tabuleiro,6,1)



if keyboard_check_pressed(vk_space){
	if jogador==1{
	pow+=10
	rift+=10}
	else{
	pow+=5
	rift+=5}
}





if keyboard_check_pressed(ord("1")){
nivel--
if nivel<1
	nivel=9
configurar_ia_nivel(nivel)
}
if keyboard_check_pressed(ord("2")){
nivel++
if nivel>9
	nivel=1
configurar_ia_nivel(nivel)
}



if peca>0 and instance_exists(peca)
if keyboard_check_pressed(ord("Z")) or keyboard_check(ord("X")){

executar=calcular_pontos(add_peca(tabuleiro,pecas[0],melhor_giro,melhor_pos)	)
tabuleiro=executar[0]
placar+=ceil(executar[1]/2)
jogadas++
alturas = calcular_alturas(tabuleiro);
jogador_x=2
peca.y=y-32*4

nova_peca()
calcular_melhor()
}

}

if jogador>0 and global.finalizado==false and game_over==false and pow_usada == 0{
if (TC_PW1 and pow >= pow_1 and pow_usada == 0) {
    pow_usada = 1
	
	with(obj_hud)
	if tabuleiro=other.id
	instance_create_depth(x+1,y+253,-100,obj_eff_skill_usada)
	
}

else if (TC_PW2 and pow >= pow_2 and room!=rm_jogo_infinito) {
    pow_usada = 2
	
	with(obj_hud)
	if tabuleiro=other.id
	instance_create_depth(x+45,y+253,-100,obj_eff_skill_usada)
	
	
}
}

if (em_destruicao == 0) {
    if (pow_usada == 1 and em_destruicao == 0) {
		if game_over==false{
			instance_create_depth(x,y,depth,obj_terremoto)
			tabuleiro = subir_tabuleiro(tabuleiro, -1)
		}
        pow -= pow_1
        pow_usada = 0
		
		if personagem_info[4] == 9{
		voltar=true
		do
		personagem_info[4]=irandom_range(1,sprite_get_number(spr_retratos)-4)
		until
		personagem_info[4] != 9
		}

		
		
		if personagem_info[4]==3 and peca>0 and instance_exists(peca) and rift_ativa{
			tabuleiro=embaralhar_tabuleiro(tabuleiro)
			
			if instance_exists(peca)
			with(peca){
				destruir_peca(1)
			}
		}


		if (personagem_info[4] == 8  and rift_ativa) { 
			destruir_topo(tabuleiro,2)
			if instance_exists(peca)
			with(peca){
				destruir_peca(1)
			}
		}
					
					
		if personagem_info[4]==5 and peca>0 and instance_exists(peca) and rift_ativa{tabuleiro=converter_blocos(tabuleiro, 2, 9) audio_play_sound(snd_bloco_bolha,0,0,global.vol_sfx)}
		
		if voltar==true{voltar=false personagem_info[4]=9}	
    } 
    else if (pow_usada == 2) {
        var efeito_aplicado = false
       
        with (obj_tabuleiro) {
            if (id != other.id and em_destruicao == 0) {
				if game_over==false{
					
					
					
					bloco=1
					
				if other.personagem_info[4]==1 and other.rift_ativa{
				bloco=0
				}
				
					tabuleiro = subir_tabuleiro(tabuleiro, 1, bloco)
					instance_create_depth(x,y,depth,obj_terremoto)
				}
                efeito_aplicado = true
				
				
				if other.personagem_info[4] == 9{
				voltar=true
				do
				other.personagem_info[4]=irandom_range(1,sprite_get_number(spr_retratos)-4)
				until
				other.personagem_info[4] != 9
				}
				
				if other.personagem_info[4]==2 and other.rift_ativa{
				tabuleiro=converter_blocos(tabuleiro, 1, 7)
				}
				
				if other.personagem_info[4]==4 and other.rift_ativa{
				tabuleiro=converter_blocos(tabuleiro, 2, 8)
				}
				
				if voltar==true{
				voltar=false
				other.personagem_info[4]=9
				}
		
		
            }
        }
        
        if (efeito_aplicado) {
			
            pow -= pow_2
            pow_usada = 0
        }
    }
}

if (jogador > 0 and !esta_animando and ((TC_CIM and (!rift_ativa or global.rift_inverte=false)) || (TC_BAI and rift_ativa and global.rift_inverte==true))){
    esta_animando = true
    anim_offset = 0
}

if (esta_animando) {
    anim_offset += vel_anim;
    
    if (anim_offset >= tamanho) {
        anim_offset = 0
        esta_animando = false
		jogador_giro--
		if peca>0 and instance_exists(peca)
		audio_play_sound(snd_peca_mudanca,0,0,global.vol_sfx*0.6)
            if (jogador_giro < 0)
                jogador_giro = 2
    }
}


