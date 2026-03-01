

gpu_set_fog(1,c_black,0,0)
draw_sprite(sprite_index,image_index,x+3,y+3)
gpu_set_fog(0,c_black,0,0)

draw_self()


var cell = 32
var start_x = x
var start_y = y

draw_set_color(c_black)
draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_font(fnt_txt)




for (var yy = 0; yy < linhas; yy++)
{
    for (var xx = 0; xx < colunas; xx++)
    {
        var draw_x = start_x + xx * cell
        var draw_y = start_y + yy * cell

        var eh_topo = (yy < 2)

        if (eh_topo)
        {
    if ((xx + yy) mod 2 == 0)
        draw_set_color(make_color_rgb(100, 10, 15))
    else
        draw_set_color(make_color_rgb(140, 20, 25))
}
        else
        {
            if ((xx + yy) mod 2 == 0)
                draw_set_color(make_color_rgb(45, 30, 20))
            else
                draw_set_color(make_color_rgb(60, 40, 28))
        }

        draw_rectangle(draw_x, draw_y, draw_x + cell, draw_y + cell, false)
    }
}



var linha_y = start_y + (2 * cell)

draw_set_color(c_white)

for (var xx = 0; xx < colunas * cell; xx += 8){
    draw_rectangle(start_x + xx,linha_y - 1,start_x + xx + 4,linha_y + 1,false)
}


for (var yy = 0; yy < linhas; yy++){
    for (var xx = 0; xx < colunas; xx++)    {
        var valor = tabuleiro[yy][xx]
		
        if (valor == -1)
            valor = sprite_get_number(sprite_blocos) - 1
        if (valor > 0)        {
			
			
            draw_sprite(sprite_blocos,valor,start_x + xx * cell,start_y + yy * cell)
        }
    }
}



draw_set_halign(fa_center)

if pow>=25{
	draw_set_alpha((sin(current_time / 200) + 1) / 2)
	draw_text_transformed(x + 191/2, y - 35, "UTILIZE SUA ENERGIA!", 0.5, 0.5, 0)
}


draw_set_alpha(1)
draw_set_color(c_black)
draw_set_halign(fa_left)



