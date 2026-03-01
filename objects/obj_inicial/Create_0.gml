


alpha=1
parou=false

tempo_logo = 0
brilho_pos = -300
brilho_vel = 14
logo_surf = -1

max_visivel = 8
scroll_inicio = 0

global.infinito_nomes = ["Normal", "Sem Poderes", "Sem Rift", "Clássico"]
global.infinito_score = array_create(4, 0)
global.infinito_min = array_create(4, 0)
global.infinito_seg = array_create(4, 0)


global.temas_cores = [
    [c_black, c_black],
	[c_red, c_blue],
	[c_maroon, c_orange],
	[c_fuchsia, c_purple],
    [c_teal, c_lime],
	[c_navy, c_dkgray],
	[c_olive, c_yellow],
	[c_grey, c_white],
    [c_aqua, c_navy], 
	[c_orange, c_purple], 
	[c_green, c_black], 
	[c_red, c_black],
    [c_yellow, c_red], 
	[c_silver, c_blue], 
	[c_purple, c_black], 
	[c_lime, c_olive],
    [c_white, c_fuchsia], 
	[c_dkgray, c_maroon]
];

global.vitorias_1=0
global.vitorias_2=0

global.rastro_peca = true
global.tema = 1
global.tema_blocos = 1
global.modo = "historia"
global.capitulo = 0
global.qtd_jogadores = 1
global.combates = 4
global.lutas = 1
global.dificuldade_arcade = 3
global.dificuldade_vs = 3
global.poderes = true
global.rift = 1
global.rift_inverte = true
global.rift_duracao = 1
global.vol_musica = 0.60
global.vol_sfx = 0.70
global.debug = false
global.forca_ia = 0.8
global.nivel_1 = 4
global.nivel_2 = 4
global.historia_sem_luta = false
global.tempo_segundos = 0
global.tempo_minutos = 0
global.fadigamento = 1	
global.filtro_rift = 1	
		
		
		
lista_capitulos = [
    "Prólogo", 
	"Cap.1 - Raimundo", 
	"Cap.2 - Iris", 
	"Cap.3 - Beep Bopi",
    "Cap.4 - Frosty", 
	"Cap.5 - Bubble", 
	"Cap.6 - K-Bum", 
	"Cap.7 - Shade",
    "Cap.8 - Lisa", 
	"Cap.9 - Vorath", 
	"Cap.10 - Recomeço", 
	"Especial - Praia"
]

status_capitulos = array_create(array_length(lista_capitulos), 0);
versao_atual = GM_version;

function scr_carregar_jogo() {
    ini_open("save.ini")
    for (var i = 0; i < array_length(lista_capitulos); i++) {
        status_capitulos[i] = ini_read_real("Progresso", "cap_" + string(i), 0)
    }
    global.tema = ini_read_real("Config", "tema", 1)
	global.tema_blocos = ini_read_real("Config", "tema_blocos", 1)
    global.vol_musica = ini_read_real("Config", "musica", 0.60)
    global.vol_sfx = ini_read_real("Config", "sfx", 0.70)
    global.rift_inverte = ini_read_real("Config", "inverte", true)
    global.rift_duracao = ini_read_real("Config", "rift_dur", 1)
    global.rastro_peca = ini_read_real("Config", "rastro", true)
    global.historia_sem_luta = ini_read_real("Config", "historia_sem_luta", false)
    global.forca_ia = ini_read_real("Config", "forca_ia", 0.8)
	global.fadigamento = ini_read_real("Config", "fadigamento", 1)
	global.filtro_rift = ini_read_real("Config", "filtro_rift", 1)
	
    for (var i = 0; i < 4; i++) {
        global.infinito_score[i] = ini_read_real("Highscores", "score_" + string(i), 0);
        global.infinito_min[i] = ini_read_real("Highscores", "min_" + string(i), 0);
        global.infinito_seg[i] = ini_read_real("Highscores", "seg_" + string(i), 0);
		show_debug_message(global.infinito_score[i])
		show_debug_message(global.infinito_min[i])
		show_debug_message(global.infinito_seg[i])
    }

    last_versao_lida = ini_read_string("Config", "novidades_lido", "0.0.0.0")
    ini_close()
    changelog_novo = (last_versao_lida != versao_atual)
}

function scr_salvar_config() {
    ini_open("save.ini")
    ini_write_real("Config", "musica", global.vol_musica)
    ini_write_real("Config", "sfx", global.vol_sfx)
    ini_write_real("Config", "inverte", global.rift_inverte)
    ini_write_real("Config", "rift_dur", global.rift_duracao)
    ini_write_real("Config", "tema", global.tema)
	ini_write_real("Config", "tema_blocos", global.tema_blocos)
    ini_write_real("Config", "rastro", global.rastro_peca)
    ini_write_real("Config", "forca_ia", global.forca_ia)
    ini_write_real("Config", "historia_sem_luta", global.historia_sem_luta)
	ini_write_real("Config", "fadigamento", global.fadigamento)
	ini_write_real("Config", "filtro_rift", global.filtro_rift)

    ini_close()
}

scr_carregar_jogo();



if !audio_is_playing(snd_musica_menu)
	global.musica_fundo=audio_play_sound(snd_musica_menu,1,1,global.vol_musica)


audio_stop_sound(snd_vitoria_arcade)
audio_stop_sound(snd_derrota_arcade)

global.dialogo_fundo=0
global.batalha_fundo=0


var index_especial = array_length(lista_capitulos) - 1
var todos_completos = true
for (var i = 0; i < index_especial; i++) {
    if (status_capitulos[i] == 0) {
        todos_completos = false
        break
    }
}

if (!todos_completos) {
    lista_capitulos[index_especial] = "Especial - BLOQUEADO"
}

image_speed = 0;

menu_principal = ["História", "Arcade", "Modo VS","Infinito", "Configurações", "Novidades","Ajuda","Sair"]
menu_arcade    = ["Iniciar", "Dificuldade", "Combates", "Poderes", "Rift", "Voltar"]
menu_vs        = ["Combater J2", "Combater CPU", "Dificuldade", "Poderes", "Rift", "Voltar"]
menu_config    = ["Tema de Fundo","Bloco","Volume Música", "Volume SFX", "Força da IA", "Fadiga da IA","Inverter Tela", "Duração Rift", "Filtro Rift", "Rastro na Peça","Pular Lutas", "Voltar"]
menu_infinito = ["Normal", "Poderes", "Rifts", "Clássico", "Voltar"];




menu_historia  = array_create(array_length(lista_capitulos) + 1)
for(var i=0; i<array_length(lista_capitulos); i++) menu_historia[i] = lista_capitulos[i]
menu_historia[array_length(lista_capitulos)] = "Voltar"

menu_atual = menu_principal
titulo_menu = "MENU PRINCIPAL"
selecionado = 0

espacamento = 32;
opcoes_x_offset = array_create(25, 0)
opcoes_escala = array_create(25, 1)
tempo_onda = 0