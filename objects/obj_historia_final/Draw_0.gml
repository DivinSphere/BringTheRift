


var cor_esq = global.temas_cores[global.tema][0]
var cor_dir = global.temas_cores[global.tema][1]


draw_set_alpha(0.2)
draw_rectangle_colour(0,0,room_width/2,room_height,cor_esq,cor_esq,cor_esq,cor_esq,0)
draw_rectangle_colour(room_width/2,0,room_width,room_height,cor_dir,cor_dir,cor_dir,cor_dir,0)
draw_set_alpha(0.4)
draw_rectangle_colour(0,0,room_width,room_height,c_black,c_black,c_black,c_black,0)
draw_set_alpha(1)

draw_set_halign(fa_center)

var titulo = ""
if (global.capitulo == 0) titulo = "-- Prólogo --"
else if (global.capitulo == -1) titulo = "-- Novidades --"
else if (global.capitulo == -2) titulo = "-- Arcade --"

else titulo = "-- Capitulo "+string(global.capitulo)+": " + string(personagens(global.personagem_1)[0]) + " --"



draw_set_color(c_yellow)
draw_text(room_width/2, 60, titulo)
draw_set_color(c_white)


draw_set_halign(fa_center)

if global.capitulo==-1{
	

var yy_inicial = 130
var espacamento = 25
var limite_desenho = min(scroll_linha + max_linhas_tela, array_length(linhas_array))

for (var i = scroll_linha; i < limite_desenho; i++) {
    if (string_char_at(linhas_array[i], 1) == "[") draw_set_color(c_yellow)
    else draw_set_color(c_white)
    
    draw_text(room_width/2, yy_inicial + ((i - scroll_linha) * espacamento), linhas_array[i])
}

}

else if global.capitulo==0
	draw_text_ext(room_width/2,100,"\n"+texto_completo,22,room_width-50)
else
	draw_text_ext(room_width/2,100,"\n"+texto_completo,22,room_width-50)



draw_set_color(c_yellow)
draw_text(room_width/2, room_height - 60, "Aperte " + TC_PW2_LETRA + " para sair")


draw_set_halign(fa_left)
draw_set_halign(fa_left)
draw_set_color(c_white)

