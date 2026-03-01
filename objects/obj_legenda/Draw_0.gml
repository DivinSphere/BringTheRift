

if room!=rm_dialogo
	draw_self()
else
	draw_set_alpha(0.8)

teclas(1)
var p1_setas = TC_SETAS_TXT
var p1_confirma = TC_PW2_LETRA
var p1_volta = TC_PW1_LETRA
var p1_pause = TC_PAUSE_LETRA
var p1_pular = TC_PW1_LETRA

teclas(2)
var p2_setas = TC_SETAS_TXT
var p2_confirma = TC_PW2_LETRA
var p2_volta = TC_PW1_LETRA

var texto_final = ""

if (room == rm_personagens) {
    if (global.modo == "vs") {
        texto_final = "P1: " + p1_setas + " MOVER | " + p1_confirma + " CONFIRMAR | " + p1_volta + " VOLTAR    |    " +
                      "P2: " + p2_setas + " MOVER | " + p2_confirma + " CONFIRMAR | " + p2_volta + " VOLTAR"
    } else {
        texto_final = "P1: " + p1_setas + " MOVER | " + p1_confirma + " CONFIRMAR | " + p1_volta + " VOLTAR"
    }
} else if (room == rm_inicial) {
    texto_final = p1_setas + " MOVER | " + string(p1_confirma) + " CONFIRMAR | " + p1_volta + " VOLTAR"
}else if (room == rm_dialogo) {
    texto_final = p1_confirma + " AVANÇAR | " + string(p1_pular) + " PULAR DIÁLOGO | " + string(p1_pause) + " PAUSAR"
}



if (room == rm_inicial && instance_exists(obj_inicial)) {

	texto_final=p1_setas + " MOVER | " + p1_confirma + " CONFIRMAR | " + p1_volta + " VOLTAR"
    var item = obj_inicial.menu_atual[obj_inicial.selecionado];
        
    switch(item) {
        case "Tema de Fundo":    texto_final = "Altera as cores de fundo do menu e da luta" break
        case "Volume Música":    texto_final = "Ajusta o volume da trilha sonora" break
        case "Volume SFX":       texto_final = "Ajusta o volume dos efeitos sonoros" break
        case "Força da IA":      texto_final = "Define a inteligência da IA, reduza caso o jogo esteja muito difícil" break
        case "Fadiga da IA":      texto_final = "Define a fadiga da IA, com o tempo ela se cansa e vai errando mais, ela piora em até 50%" break
        case "Inverter Tela":    texto_final = "Gira a tela quando um Rift acontece, também inverte alguns controles" break
        case "Duração Rift":     texto_final = "Tempo que o modo Rift permanece ativo durante a partida" break
        case "Rastro na Peça":   texto_final = "Ativa/Desativa a estética do rastro visual nas peças" break
        case "Pular Lutas":      texto_final = "Permite avançar a história sem os combates, apenas vendo os diálogos" break
        case "Filtro Rift":      texto_final = "Altera a intensidade do filtro aplicado quando em Rift, podendo desativar ele" break
        case "Bloco":      texto_final = "Muda o tema visual do bloco entre um dos disponíveis" break
        case "Normal":   texto_final = "Modo de jogo com tudo habilitado, sobe o tabuleiro  a cada 5 peças inicialmente" break
        case "Poderes":      texto_final = "Apena o poder de Suporte habilitado, sobe o tabuleiro a cada 6 peças inicialmente" break
        case "Rifts":      texto_final = "Apenas o Rift habilitado, sobe a cada 7 peças inicialmente" break
        case "Clássico":      texto_final = "Sem Rift e sem Suporte, apenas habilidade, não sobe o tabuleiro" break
    
	
	}

	
}




draw_set_halign(fa_center)
draw_set_color(c_white)
draw_set_font(fnt_txt)
draw_set_alpha(1)
draw_text_transformed(x,y - 7,texto_final,0.5, 0.5, 0)



