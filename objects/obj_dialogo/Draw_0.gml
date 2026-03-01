
gpu_set_fog(1,c_black,0,0)
draw_sprite_ext(sprite_index,0,x+3,y+3,image_xscale,image_yscale,image_angle,c_white,1)
gpu_set_fog(0,c_black,0,0)

draw_self()


var ctrl = obj_dialogo_controle

if (ctrl.acabou) exit

if (lado == 1) {

    draw_sprite_ext(spr_retratos,ctrl.foto_1,x + 10 * image_xscale,y + 10,6 * image_xscale,6,0,c_white,1)

    draw_set_halign(fa_center)
    draw_text(x + 330, y + 15, ctrl.nomes_1)

    draw_set_halign(fa_left)
    draw_text_ext(x + 240, y + 70, ctrl.texto_1, 18, 610)

    draw_sprite_ext(spr_retratos,sprite_get_number(spr_retratos) - 1,x + 10,y + 10,6,6,0,c_white,max(ctrl.fade_1,0))
	
	if ctrl.pessoa==1 and ctrl.texto_completo==ctrl.texto_digitado{draw_text_colour(x + 780, y + 150,"[OK]",c_yellow,c_yellow,c_yellow,c_yellow,image_alpha)}
}


else {

    draw_sprite_ext(spr_retratos,ctrl.foto_2,x + 10 * image_xscale,y + 10,6 * image_xscale,6,0,c_white,1)

    draw_set_halign(fa_center)
	
    draw_text(x - 330, y + 15, ctrl.nomes_2)

    draw_set_halign(fa_left);
    draw_text_ext(x - 845, y + 70, ctrl.texto_2, 18, 610)

	draw_sprite_ext(spr_retratos,sprite_get_number(spr_retratos) - 1,x - 10,y + 10,-6,6,0,c_white,max(ctrl.fade_2,0))
	
	if ctrl.pessoa==2 and ctrl.texto_completo==ctrl.texto_digitado{draw_text_colour(x - 300, y + 150,"[OK]",c_yellow,c_yellow,c_yellow,c_yellow,image_alpha)}
}





