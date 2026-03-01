var cor_esq = global.temas_cores[global.tema][0];
var cor_dir = global.temas_cores[global.tema][1];
draw_set_alpha(0.3);
draw_rectangle_colour(0,0,room_width,room_height,c_black,c_black,c_black,c_black,0);
draw_set_alpha(1);

draw_set_halign(fa_center);

var titulo_pag = (pagina_atual == 0) ? "Controles" : paginas_info[pagina_atual-1].titulo;
draw_set_color(c_yellow);
draw_text_transformed(room_width/2, 40, "<< "+titulo_pag + " (" + string(pagina_atual + 1) + "/" + string(total_paginas) + ") >>", 1.2, 1.2, 0);


if (pagina_atual == 0) {
    
    var yy = 120;
    var col1 = room_width * 0.25
    var col2 = room_width * 0.75
    var col_meio = room_width / 2
    draw_set_color(c_aqua);
    draw_text(col1, yy, "JOGADOR 1");
    draw_text(col2, yy, "JOGADOR 2");
    
    yy += 50;
    
    teclas(1);
    var p1_setas = TC_SETAS_TXT; 
    var p1_sup = TC_PW1_LETRA; 
    var p1_atk = TC_PW2_LETRA;
    
    teclas(2);
    var p2_setas = TC_SETAS_TXT; 
    var p2_sup = TC_PW1_LETRA; 
    var p2_atk = TC_PW2_LETRA;

    var acoes = [
        ["Mover", p1_setas, p2_setas],
        ["Girar Peça", "↑", "↑"],
        ["Descer Rápido", "↓", "↓"],
        ["Habilidade Suporte", p1_sup, p2_sup],
        ["Habilidade Ataque", p1_atk, p2_atk],
		["Controles Disponíveis", "", ""]
    ];

    for (var i = 0; i < array_length(acoes); i++) {
        var info = acoes[i]
        draw_set_color(c_gray)
        draw_text(col_meio, yy, info[0])
        draw_set_color(c_white)
        draw_text(col1, yy, info[1])
        draw_text(col2, yy, info[2])
        yy += 45
    }

} else {
    draw_set_color(c_white);
    draw_text_ext(room_width/2, 100, "\n"+paginas_info[pagina_atual-1].texto, 30, room_width - 120);
}

teclas(1)
draw_set_color(c_yellow);
draw_text(room_width/2, room_height - 50, "Aperte " + TC_PW2_LETRA + " para Sair");
draw_set_color(c_white);
draw_set_halign(fa_left)