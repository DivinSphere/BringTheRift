

gpu_set_fog(1,c_black,0,0)
draw_sprite_ext(sprite_index,image_index,x+3,y+3,image_xscale,image_yscale,0,c_white,image_alpha)
gpu_set_fog(0,c_black,0,0)

draw_self()

var hud_esquerda, hud_direita
with (obj_hud_selecao) {
    if (x < room_width/2) hud_esquerda = id
    else hud_direita = id
}

if (global.personagem_1 == perso) {
    var hx = hud_esquerda.x
    var hy = hud_esquerda.y



    draw_sprite_ext(spr_retratos_moldura,0,x,y,image_xscale,image_yscale,image_angle,c_white,1)
    draw_sprite_ext(spr_retratos_moldura,1,x,y,image_xscale,image_yscale,image_angle,c_white, blink_j1 ? blink_alpha_j1 : 0)
    draw_sprite_ext(sprite_index,perso,hx+10,hy+10,6,6,image_angle,c_white,1)
    draw_sprite_ext(sprite_index,image_number-1,hx+10,hy+10,6,6,image_angle,c_white,obj_controle.blink_j1)

    draw_set_font(fnt_txt)
    draw_set_halign(fa_center)
    draw_text(hx+110, hy+235, nome)

    draw_set_halign(fa_left);
    draw_text_transformed(hx+14, hy+279,"Cor Favorita: "+cor_nome,0.5,0.5,0)
    draw_text_ext_transformed(hx+14, hy+295,"Rift: "+rift,18,385,0.5,0.5,0)
}

if (global.personagem_2 == perso) {
    var hx = hud_direita.x;
    var hy = hud_direita.y;


	if global.modo!="historia" and global.modo!="arcade"{
    draw_sprite_ext(spr_retratos_moldura,2+(global.personagem_2==global.personagem_1),x,y,image_xscale,image_yscale,image_angle,c_white,1)
    draw_sprite_ext(spr_retratos_moldura,1+(global.personagem_2==global.personagem_1)*3,x,y,image_xscale,image_yscale,image_angle,c_white, blink_j2 ? blink_alpha_j2 : 0)
	}
    draw_sprite_ext(sprite_index,perso,hx+10,hy+10,6,6,image_angle,c_white,1)

    draw_sprite_ext(sprite_index,image_number-1,hx+10,hy+10,6,6,image_angle,c_white,obj_controle.blink_j2)


    draw_set_font(fnt_txt)
    draw_set_halign(fa_center)
    draw_text(hx+110, hy+235, nome)

    draw_set_halign(fa_left)
    draw_text_transformed(hx+14, hy+279,"Cor Favorita: "+cor_nome,0.5,0.5,0)
    draw_text_ext_transformed(hx+14, hy+295,"Rift: "+rift,18,385,0.5,0.5,0)
}