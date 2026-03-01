
if (pausado) {
	
    draw_set_alpha(0.6)
    draw_set_color(c_black)
    draw_rectangle(0, 0, room_width, room_height, false)
    draw_set_alpha(1)
	
    draw_set_font(fnt_txt)
    draw_set_halign(fa_center)
    draw_set_valign(fa_middle)
	
    draw_set_color(c_white);
    draw_text_transformed(room_width/2, room_height/2 - 120, "JOGO PAUSADO", 1.4, 1.4, 0)

    var espacamento = 40
    for (var i = 0; i < array_length(opcoes); i++) {
        var e_sel = (i == selecionado)
        var cor = e_sel ? c_yellow : c_white
        
        draw_set_color(cor)
        draw_text_transformed(room_width/2, room_height/2 + (i * espacamento), opcoes[i], opcoes_escala[i], opcoes_escala[i], 0)
    }
    
    draw_set_valign(fa_top)
    draw_set_color(c_gray)
    
	
	

var txt_legenda = TC_SETAS_TXT + " MOVER | " + TC_PW2_LETRA + " CONFIRMAR | " + TC_PW1_LETRA + " ou ESC ou ENTER para Voltar"

draw_set_halign(fa_center)
draw_set_color(c_white)
draw_text_transformed(room_width / 2,room_height - 50,txt_legenda,0.5, 0.5, 0)


}