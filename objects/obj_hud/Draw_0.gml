



draw_set_valign(fa_center)

if global.rift==0{
	tabuleiro.rift=0
}

if global.rift==2 and global.finalizado==false{
	tabuleiro.rift=30
	tabuleiro.rift_ativa=true
}

if global.poderes==0{
	tabuleiro.pow=0
}


gpu_set_fog(1,c_black,0,0)
draw_sprite(sprite_index,image_index,x+3,y+3)
gpu_set_fog(0,c_black,0,0)

draw_self()


if (tabuleiro.coroa) {
    draw_sprite(spr_coroa_poder, 0, x + 43, y - 15 + subida_descida)
}

start_x=x+32+9
start_y=y+131+10

if tabuleiro.pow>30
	tabuleiro.pow=30
	
if tabuleiro.rift>30
	tabuleiro.rift=30
	
	
for (var pos = 0; pos < 3; pos++)
{
    var valor = tabuleiro.pecas[1][(pos) % 3]
    draw_sprite(tabuleiro.sprite_blocos,valor,start_x,start_y +pos * 32)
}



var score_str = string(tabuleiro.placar)

while (string_length(score_str) < 4){score_str = "0" + score_str}


draw_text_color(x+12, y+108,score_str, c_white, c_white, c_white, c_white, 1)


var p = clamp(pow / 30, 0, 1)
var fill = (240-138) * p

var c1 = c_lime
var c2 = c_green

if (pow >= 30)
{
    if ((current_time div 120) mod 2 == 0)
    {
        c1 = c_yellow
        c2 = c_orange
    }
}

draw_rectangle_colour(x+10,y+240 - fill,x+16,y+240,c1, c2, c2, c1,false)





var p2 = clamp(tabuleiro.rift / 30, 0, 1)

var fill2 = lerp(10, 75, p2)

var c12 = make_color_rgb(128, 0, 128)
var c22 = make_color_rgb(200, 100, 200)

if (tabuleiro.rift_ativa)
{
    if ((current_time div 120) mod 2 == 0)
    {
        c12 = make_color_rgb(255, 0, 255)
        c22 = make_color_rgb(255, 100, 200)
    }
}

draw_rectangle_colour(x+10, y+324,x+fill2, y+335,c12, c12, c22, c22,false)




function draw_skill(_x,_y,_custo)
{
    var ativo = pow >= _custo

    if (!ativo)
    {
        draw_set_alpha(0.4)
        draw_rectangle_colour(_x,_y,_x+35,_y+33+21,c_black,c_black,c_black,c_black,false)
        draw_set_alpha(1)
    }
    else
    {
        if ((current_time div 200) mod 2 == 0)
        {
			draw_set_alpha(0.1)
            draw_rectangle_colour(_x-2,_y-2,_x+38,_y+36+21,c_yellow,c_yellow,c_yellow,c_yellow,false)
			draw_set_alpha(1)
        }
    }
}






draw_set_colour(c_white)


draw_text(x+13,y+293, tabuleiro.TC_PW1_LETRA)
draw_text(x+58,y+293, tabuleiro.TC_PW2_LETRA)
draw_text_transformed(x+28,y+330,"RIFT",0.5,0.5,0)




draw_skill(x+3,y+255,tabuleiro.pow_1)

if room!=rm_jogo_infinito
draw_skill(x+47,y+255,tabuleiro.pow_2)
else
draw_skill(x+47,y+255,300)

draw_sprite_ext(spr_retratos,tabuleiro.personagem,x+10,y+10,2,2,0,c_white,1)


if dano>0 and x<room_width/2{
gpu_set_fog(true,c_white,0,0)
draw_sprite_ext(spr_retratos,sprite_get_number(spr_retratos)-2,x+10,y+10,2,2,0,c_white,dano)
gpu_set_fog(false,c_white,0,0)
}


