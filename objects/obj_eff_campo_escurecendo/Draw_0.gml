


draw_set_colour(c_white)
draw_set_alpha(image_alpha)

draw_rectangle_colour(x,y,x+196,y+420,c_black,c_black,c_black,c_black,0)


draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_font(fnt_txt_grande)

draw_set_alpha(1)



if tipo=1{
	draw_text(x+196/2,y+420/2,"GAME\nOVER")
	
if global.novo_placar==true
	draw_text_transformed_colour(x+196/2,y+770/2,"Novo\nRecorde!",0.5,0.5,0,c_white,c_white,c_white,c_white,(sin(current_time / 100) + 1) / 2)
	
}else{
	draw_text(x+200/2,y+420/2,"VENCEU")
}
	
draw_set_valign(fa_left)
draw_set_halign(fa_top)
draw_set_font(fnt_txt)


