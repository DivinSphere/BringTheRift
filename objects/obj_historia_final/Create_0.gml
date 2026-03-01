/// @description Configuração do Mudanças e Finais
depth = -10;
teclas()

scroll_linha = 0;    // Linha inicial da visualização
max_linhas_tela = 12 // Quantidade de linhas que cabem sem amontoar

texto_completo = "";

if (global.capitulo == -2) {
    // --- RELATÓRIO DE VITÓRIA ARCADE ---
var _tempo_txt = string(global.tempo_minutos) + "m " + string(global.tempo_segundos) + "s";
    
    if (global.vidas <= 0) {
		audio_stop_all()
		audio_play_sound(snd_derrota_arcade,0,0,global.vol_sfx)
		
		
        texto_completo = "!!! FIM DE JOGO - DERROTA !!!\n" +
                         "\n" +
                         "O desafio foi maior que suas forças...\n\n" +
                         "Dificuldade: " + string(global.dificuldade_arcade) + "\n" +
                         "Batalhas vencidas: " + string(global.lutas - 1) + " / " + string(global.combates) + "\n" +
                         "Tempo de Partida: " + _tempo_txt + "\n" +
                         "Não desista, Rifter!\nVolte para a Academia Nexus " +
                         "e treine suas habilidades para a próxima batalha.";
    } 
    else {
		audio_stop_all()
		audio_play_sound(snd_vitoria_arcade,0,0,global.vol_sfx)
		
		
        texto_completo = "!!! VITÓRIA NO MODO ARCADE !!!\n" +
		
		
                         "\n" +
                         "Dificuldade: " + string(global.dificuldade_arcade) + "\n" +
                         "Batalhas vencidas: " + string(global.lutas - 1) + " / " + string(global.combates) + "\n" +
                         "Tempo de Partida: " + _tempo_txt + "\n" +
                         "Vidas Restantes: " + string(global.vidas) + " / 3\n\n" +
                         "Parabéns! Você se provou um verdadeiro Rifter!\n" +
                         "A Épsilon está te observando!";
    }
	
}else
if (global.capitulo >= 0) {
    // Se for um final de personagem
    texto_completo = scr_finais()
	
ini_open("save.ini")
ini_write_real("Progresso", "cap_" + string(global.capitulo), 1)
ini_close()

		
		
		if global.capitulo>0{
			audio_stop_all()
			audio_play_sound(snd_vitoria_arcade,0,0,global.vol_sfx)
		}

} else {
	
texto_completo = 
@"[v1.0] - XX/XX/2026
Lançamento da versão de Game JAM

[v0.6] - 1/03/2026
Modo infinito com placares

[v0.5] - 28/02/2026
Sistema de Fadiga IA
- Quanto mais a IA joga, pior ela fica
- Configuração de Fadiga
Buff em Raimundo
Controle de Filtro Rift

[v0.4] - 27/02/2026
Configuração de pular as lutas do modo história
Legenda para todas as configurações
Adicionado Sons para o jogo
Adicionado episódio especial!
Diversos polimentos em mecânicas


[v0.3] - 26/02/2026
História completa de K-Bum, Lisa, Vorath, Shade
História completa do jogo + episódio especial

[v0.2] - 25/02/2026
Adicionado menu Ajuda
Personagem Lisa, Chefe da Épsilon!
História completa de Bopi e Bubble

[v0.1] - 24/02/2026
Suporte a controles adicionado, experimente!
Duração de Rift adicionado nas configurações
Adição de Novidades

[???] - Em planejamento
Modo 3 jogadores planejado, porém deixado pro futuro

"




}

// O segredo: Transforma o texto em uma lista de linhas individuais
linhas_array = string_split(texto_completo, "\n")

// Variável para o rodapé (Dinâmica com o controle)
msg_continuar = "Aperte <" + TC_PW2_LETRA + "> para continuar";