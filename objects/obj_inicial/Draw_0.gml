var cor_esq = global.temas_cores[global.tema][0]
var cor_dir = global.temas_cores[global.tema][1]

draw_set_alpha(0.2)
draw_rectangle_colour(0, 0, room_width/2, room_height, cor_dir, cor_dir, cor_dir, cor_dir, 0)
draw_rectangle_colour(room_width/2, 0, room_width, room_height, cor_esq, cor_esq, cor_esq, cor_esq, 0)
draw_set_alpha(1)



var amplitude_y = 6
var yy_flutuar = y + sin(tempo_logo) * amplitude_y
if (!surface_exists(logo_surf)) logo_surf = surface_create(sprite_width * 1.5, sprite_height * 1.5)



surface_set_target(logo_surf)
draw_clear_alpha(c_black, 0)
var surf_center_x = surface_get_width(logo_surf) / 2
var surf_center_y = surface_get_height(logo_surf) / 2
draw_sprite_ext(sprite_index, image_index, surf_center_x, surf_center_y, 1, 1, 0, c_white, 1)
gpu_set_blendmode_ext_sepalpha(bm_dest_alpha, bm_zero, bm_zero, bm_one)
var x_luz = (surf_center_x - sprite_width/2) + brilho_pos
draw_primitive_begin(pr_trianglestrip)
    draw_vertex(x_luz - 50, 0); draw_vertex(x_luz, 0)
    draw_vertex(x_luz - 150, surface_get_height(logo_surf))
	draw_vertex(x_luz - 100, surface_get_height(logo_surf))
draw_primitive_end()
gpu_set_blendmode(bm_normal)
surface_reset_target()



gpu_set_fog(1,c_black,0,0)
draw_sprite_ext(sprite_index,0,x+3,3+yy_flutuar,1,1,image_angle,c_white,0.3)
gpu_set_fog(0,c_black,0,0)


draw_sprite_ext(sprite_index, image_index, x, yy_flutuar, 1, 1, 0, image_blend, image_alpha)
draw_surface_ext(logo_surf, x - surf_center_x, yy_flutuar - surf_center_y, 1, 1, 0, c_white, 0.4)


draw_set_halign(fa_left);
draw_set_font(fnt_txt);

var start_x = 520
var start_y = room_height * 0.40 - 30

var loop_inicio = scroll_inicio
var loop_fim = min(scroll_inicio + max_visivel, array_length(menu_atual))

if (scroll_inicio > 0) {
    draw_set_halign(fa_center)
    draw_text(start_x + 120, start_y - 20, "↑")
}

draw_set_alpha(alpha)
draw_set_halign(fa_left)
draw_set_color(c_white)
draw_text_transformed(start_x, start_y - 70, titulo_menu, 1.2, 1.2, 0)
draw_line_width(start_x, start_y - 45, start_x + 180, start_y - 45, 2)

for (var i = loop_inicio; i < loop_fim; i++) {
    var e_sel = (i == selecionado)
    var texto = menu_atual[i]
    
    if (texto == "Novidades" && changelog_novo) {
        texto += " (LEIA)"
    }
	
	else if (texto == "Força da IA")
	    texto += " <" + string_trim(string_format(global.forca_ia, 1, 1)) + "x>"
    
	else if (texto == "Fadiga da IA")
	    texto += " <" + string_trim(string_format(global.fadigamento, 1, 1)) + "x>"
    
	
    else if (menu_atual == menu_historia && i < array_length(status_capitulos)) {
        if (status_capitulos[i] == 1) texto += " (OK)"
    }
    
else if (menu_atual == menu_infinito && i < 4) {
    var high = global.infinito_score[i];
    
    if (high > 0) {
        var score_str = string_replace_all(string_format(high, 4, 0), " ", "0");
        
        var min_str = string_replace_all(string_format(global.infinito_min[i], 2, 0), " ", "0");
        var seg_str = string_replace_all(string_format(global.infinito_seg[i], 2, 0), " ", "0");
        
        texto += " <" + score_str + "-" + min_str + ":" + seg_str + ">";
    } else {
        texto += " <Zerado>";
    }
}
	
    else if (texto == "Rastro na Peça")		texto += global.rastro_peca ? " <SIM>" : " <NÃO>"

    else if (texto == "Pular Lutas")			texto += global.historia_sem_luta ? " <SIM>" : " <NÃO>"
    
	
	
    else if (texto == "Dificuldade") {
        var val = (titulo_menu == "ARCADE") ? global.dificuldade_arcade : global.dificuldade_vs
        texto += " <" + string(val) + ">"
    }
    else if (texto == "Tema de Fundo") { texto += " <" + string(global.tema) + ">" }

    else if (texto == "Filtro Rift") { texto += " <" + string(global.filtro_rift*100) + "%>" }



	
else if (texto == "Bloco") { 
	
	if global.tema_blocos==1
		bloco="Quadrado"
		

	if global.tema_blocos==2
		bloco="Circular"
		
	if global.tema_blocos==3
		bloco="Alimentos"
		
	if global.tema_blocos==4
		bloco="Minimalista"
		
	if global.tema_blocos==5
		bloco="Números"
		
	if global.tema_blocos==6
		bloco="Retratos"
		
	texto += " <" + bloco + ">" 
	}
	
	
	


	
	
    else if (texto == "Combates") { texto += " <" + string(global.combates) + ">" }
    else if (texto == "Poderes") { texto += global.poderes ? " <SIM>" : " <NÃO>" }
    else if (texto == "Inverter Tela") { texto += global.rift_inverte ? " <SIM>" : " <NÃO>" }
    else if (texto == "Duração Rift") { texto += " <" + string_trim(string_format(global.rift_duracao, 1, 1)) + "x>" }
    else if (texto == "Rift") {
        var r_txt = ["NÃO", "SIM", "INFINITO"]
        texto += " <" + r_txt[global.rift] + ">"
    } 
    else if (texto == "Volume Música") { texto += " <" + string(round(global.vol_musica*100)) + "%>"}
    else if (texto == "Volume SFX") { texto += " <" + string(round(global.vol_sfx*100)) + "%>"}


    var cor = e_sel ? c_yellow : c_white
    draw_set_color(cor)
    draw_set_halign(fa_left)
    
    var draw_y = start_y + ((i - loop_inicio) * espacamento)
    draw_text_transformed(start_x + opcoes_x_offset[i], draw_y, texto, opcoes_escala[i], opcoes_escala[i], 0)
	
	
	
	var esta_bloqueado = string_pos("BLOQUEADO", texto) > 0

    if (esta_bloqueado) {
        cor = c_gray
    } else {
        cor = e_sel ? c_yellow : c_white
    }

    draw_set_color(cor);
    draw_set_halign(fa_left)
    
    draw_y = start_y + ((i - loop_inicio) * espacamento)
    draw_text_transformed(start_x + opcoes_x_offset[i], draw_y, texto, opcoes_escala[i], opcoes_escala[i], 0)
	
	
	
}

draw_set_colour(c_white)

if (scroll_inicio + max_visivel < array_length(menu_atual)) {
    draw_set_halign(fa_center)
    var seta_y = start_y + (max_visivel * espacamento)
    draw_text(start_x + 120, seta_y, "↓")
}

draw_set_alpha(1)


draw_set_halign(fa_center)

