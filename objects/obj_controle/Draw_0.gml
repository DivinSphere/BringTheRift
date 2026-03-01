



var cor_esq = global.temas_cores[global.tema][0]
var cor_dir = global.temas_cores[global.tema][1]

draw_set_alpha(0.2)

if room=rm_dialogo{
draw_rectangle_colour(0,0,room_width,room_height/2,cor_esq,cor_esq,cor_esq,cor_esq,0)
draw_rectangle_colour(0,room_height/2,room_width,room_height,cor_dir,cor_dir,cor_dir,cor_dir,0)
}
else{
draw_rectangle_colour(0,0,room_width/2,room_height,cor_esq,cor_esq,cor_esq,cor_esq,0)
draw_rectangle_colour(room_width/2,0,room_width,room_height,cor_dir,cor_dir,cor_dir,cor_dir,0)
}

draw_set_alpha(1)

if (room == rm_personagens) {
    draw_set_font(fnt_txt_grande)
    draw_set_halign(fa_center)
   
    var _txt = string_upper(string_replace_all(global.modo, "_", " "))
    var _xx = room_width / 2
    var _yy = 80



    draw_set_color(c_black)
    draw_text(_xx + 4, _yy + 4, _txt)

if global.modo=="vs" or global.modo=="vs_cpu"{
	draw_text(room_width/2+4,130+4,string(global.vitorias_1)+" x "+string(global.vitorias_2))
}

    draw_set_color(c_white)

if global.modo=="vs" or global.modo=="vs_cpu"{
	draw_text(room_width/2,130,string(global.vitorias_1)+" x "+string(global.vitorias_2))
}
	
	
    draw_text(_xx, _yy, _txt)
   
    draw_set_halign(fa_left)
    draw_set_font(fnt_txt)
}


