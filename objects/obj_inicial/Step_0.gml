
audio_sound_gain(global.musica_fundo,global.vol_musica)


if alpha<1
	alpha+=0.05



teclas(1) 
tempo_logo += 0.05
brilho_pos += brilho_vel
if (brilho_pos > sprite_width + 600) brilho_pos = -600;

var up = TC_CIM, down = TC_BAI, left = TC_ESQ, right = TC_DIR
var confirmar = TC_PW2, voltar = TC_PW1
var tamanho = array_length(menu_atual)


if parou==true{
	confirmar=0
	up=0
	down=0
	left=0
	right=0
	voltar=0
	
	
}




if (up){selecionado-- audio_play_sound(snd_menu,0,0,global.vol_sfx)}
if (down){selecionado++ audio_play_sound(snd_menu,0,0,global.vol_sfx)}
selecionado = (selecionado + tamanho) % tamanho



if (selecionado >= scroll_inicio + max_visivel) {
    scroll_inicio = selecionado - max_visivel + 1
} else if (selecionado < scroll_inicio) {
    scroll_inicio = selecionado
}

if !instance_exists(eff_transicao_sumindo)
if (confirmar or (TC_PAUSE and voltar==false)) {
	
	audio_play_sound(snd_menu_ok,0,0,global.vol_sfx)
	
    var opcao_nome = menu_atual[selecionado]
    
    if (menu_atual == menu_historia && opcao_nome != "Voltar") {
		
		
		
		var index_especial = array_length(lista_capitulos) - 1
    
		var pode_acessar = true
		if (selecionado == index_especial) {
		for (var i = 0; i < index_especial; i++) {
		if (status_capitulos[i] == 0) {
		pode_acessar = false
		break
		}
		}
		}
    
		if (pode_acessar) {
		global.modo = "historia"
		global.capitulo = selecionado 
		global.qtd_jogadores = 1
		room_goto(selecionado == 0 ? rm_historia_final : rm_dialogo)
		} else {
		// Opcional: Tocar som de erro ou mostrar mensagem "Bloqueado"
		}
	
	
    }
    
    switch(opcao_nome) {
        case "História": 
            menu_atual = menu_historia
            titulo_menu = "MODO HISTÓRIA"
            selecionado = 0
			scroll_inicio = 0
			alpha=0.3
            break;
            
        case "Arcade":
            menu_atual = menu_arcade
            titulo_menu = "ARCADE"
            selecionado = 0
			alpha=0.3
            break;
            
        case "Iniciar": 
            global.modo = "arcade"
            global.qtd_jogadores = 1
            room_goto(rm_personagens)
            break

		case "Novidades":
		    if (changelog_novo) {
		        changelog_novo = false
		        last_versao_lida = versao_atual
        
		        ini_open("save.ini")
		        ini_write_string("Config", "novidades_lido", versao_atual)
		        ini_close()
		    }
    
		    global.modo = "historia"
		    global.capitulo = -1
		    global.qtd_jogadores = 1
		    room_goto(rm_historia_final)
		    break;
	
			
        case "Modo VS": 
			alpha=0.3
            menu_atual = menu_vs
            titulo_menu = "Modo VS"
            selecionado = 0
            break;
            
        case "Combater J2": 
            global.modo = "vs"
            global.qtd_jogadores = 2
            room_goto(rm_personagens)
            break;
            
        case "Combater CPU": 
            global.modo = "vs_cpu"
            global.qtd_jogadores = 1
            room_goto(rm_personagens)
            break;
            
        case "Configurações": 
			alpha=0.3
            menu_atual = menu_config
			scroll_inicio = 0
            titulo_menu = "CONFIGURAÇÕES"
            selecionado = 0
            break;
			
        case "Ajuda": 
            global.modo = "ajuda"
            global.qtd_jogadores = 1
            room_goto(rm_ajuda)
            break;
			
case "Infinito": 
    menu_atual = menu_infinito;
    titulo_menu = "MODO INFINITO";
    selecionado = 0;
    break;

case "Normal":
case "Poderes":
case "Rifts":
case "Clássico":

switch(selecionado) {
    case 0:
        global.poderes = true;
        global.rift = 1
        break;
    case 1:
        global.poderes = true;
        global.rift = 0; 
        break;
    case 2:
        global.poderes = false;
        global.rift = 1
        break;
    case 3:
        global.poderes = false;
        global.rift = 0;
        break;
}


global.personagem_1=1
global.personagem_2=1
    global.modo = "infinito"
    global.submodo_infinito = selecionado
    room_goto(rm_jogo_infinito);
    break;
	
	
	
            
        case "Sair": 
            instance_create_depth(0,0,-1000,eff_transicao_aparecendo)
			parou=true
            break;
            
        case "Voltar": 
			alpha=0.3
			scroll_inicio = 0
            if (menu_atual == menu_config) scr_salvar_config()
            menu_atual = menu_principal
            titulo_menu = "MENU PRINCIPAL"
            selecionado = 0
            break;
    }
}
if !instance_exists(eff_transicao_sumindo)
if (voltar) {
	
    if (menu_atual != menu_principal) {
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
        if (menu_atual == menu_config) scr_salvar_config()
        menu_atual = menu_principal
        titulo_menu = "MENU PRINCIPAL"
		alpha=0.3
        selecionado = 0
    } else {
		if selecionado!=7
			audio_play_sound(snd_menu,0,0,global.vol_sfx)
        selecionado = 7
    }
}

var item = menu_atual[selecionado]
if (left || right) {
    var dir = right - left
	
    
	
    if (item == "Dificuldade") {
        if (titulo_menu == "ARCADE") {
			audio_play_sound(snd_menu,0,0,global.vol_sfx)
            global.dificuldade_arcade += dir;
            if (global.dificuldade_arcade > 9) global.dificuldade_arcade = 1
            if (global.dificuldade_arcade < 1) global.dificuldade_arcade = 9
        } else {
            global.dificuldade_vs += dir
			audio_play_sound(snd_menu,0,0,global.vol_sfx)
            if (global.dificuldade_vs > 9) global.dificuldade_vs = 1
            if (global.dificuldade_vs < 1) global.dificuldade_vs = 9
        }
    }
	if (item == "Rastro na Peça") {
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
	    global.rastro_peca = !global.rastro_peca
	}

	
    if (item == "Filtro Rift") {
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
        global.filtro_rift += dir*0.25
        if (global.filtro_rift > 1.5) global.filtro_rift = 0
        if (global.filtro_rift < 0) global.filtro_rift = 1.5
    }
	
	if (item == "Pular Lutas") {
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
	    global.historia_sem_luta = !global.historia_sem_luta
	}

    if (item == "Combates") {
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
        global.combates += dir
        if (global.combates > 9) global.combates = 4
        if (global.combates < 4) global.combates = 9
    }
    
    if (item == "Poderes"){
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
		global.poderes = !global.poderes
	}
    
    if (item == "Rift") {
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
		global.rift = (global.rift + dir + 3) % 3
		}
    
    if (item == "Inverter Tela"){
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
		global.rift_inverte = !global.rift_inverte
	}
    
    if (item == "Volume Música") {
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
        global.vol_musica = clamp(global.vol_musica + (dir*5)/100, 0, 1)
    }
    
    if (item == "Volume SFX") {
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
        global.vol_sfx = clamp(global.vol_sfx + (dir*5)/100, 0, 1) 
    }
    
    if (item == "Duração Rift") {
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
        var duracoes = [0.5, 1, 1.5, 2];
        var atual_idx = 0;
        if (global.rift_duracao == 1.0) atual_idx = 1
        if (global.rift_duracao == 1.5) atual_idx = 2
        if (global.rift_duracao == 2.0) atual_idx = 3
        
        atual_idx = (atual_idx + dir + 4) % 4
        global.rift_duracao = duracoes[atual_idx]
    }
    
    if (item == "Tema de Fundo") {
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
        var total_temas = array_length(global.temas_cores)
        global.tema += dir
        if (global.tema >= total_temas) global.tema = 1
        if (global.tema < 1) global.tema = total_temas - 1
    }
	
    if (item == "Bloco") {
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
        global.tema_blocos += dir
        if (global.tema_blocos > 6) global.tema_blocos = 1
        if (global.tema_blocos < 1) global.tema_blocos = 6
    }
	
	
	
	if (item == "Força da IA") {
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
	    global.forca_ia += dir * 0.1
	    global.forca_ia = clamp(global.forca_ia, 0.4, 1.5)
	}
	
	if (item == "Fadiga da IA") {
		audio_play_sound(snd_menu,0,0,global.vol_sfx)
	    global.fadigamento += dir * 0.1
	    global.fadigamento = clamp(global.fadigamento, 0, 3)
	}


}

for (var i = 0; i < tamanho; i++) {
    var alvo_x = (i == selecionado) ? 25 : 0
    var alvo_escala = (i == selecionado) ? 1.2 : 1.0
    opcoes_x_offset[i] = lerp(opcoes_x_offset[i], alvo_x, 0.2)
    opcoes_escala[i] = lerp(opcoes_escala[i], alvo_escala, 0.2)
}