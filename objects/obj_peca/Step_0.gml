if global.finalizado==true{
	


for (var i = 0; i < 12; i++)
{
    for (var j = 0; j < 3; j++)
    {
        var obj = instance_create_depth(x + 16, y + 16 + j * 32, depth - 50, obj_particula);
        obj.image_index = irandom_range(1, 6);
        obj.tabuleiro = tabuleiro;
    }
}
	
	tabuleiro.peca=0
	instance_destroy()
}



xx = (x - tabuleiro.x) / 32
yy = floor((y - tabuleiro.y) / 32) + 2
yy2 = ceil((y - tabuleiro.y) / 32) + 2
var yy_check = clamp(yy2, 0, tabuleiro.linhas - 1);

if tabuleiro.jogador>0{
if tabuleiro.TC_ESQ_LOOP and !tabuleiro.TC_DIR {
    if move_dir != -1 {
        move_dir = -1
        move_delay = velocidade_inicial

        if xx > 0 and tabuleiro.tabuleiro[yy_check][xx-1] == 0 {
            tabuleiro.jogador_x = xx - 1
            x = tabuleiro.x + 32 * tabuleiro.jogador_x
			audio_play_sound(snd_peca_movendo,0,0,global.vol_sfx*0.6)
        }
    }
}
else if tabuleiro.TC_DIR_LOOP and !tabuleiro.TC_ESQ  {
    if move_dir != 1 {
        move_dir = 1
        move_delay = velocidade_inicial

        if xx < tabuleiro.colunas - 1 and tabuleiro.tabuleiro[max(yy2,0)][xx+1] == 0 {
            tabuleiro.jogador_x = xx + 1
			audio_play_sound(snd_peca_movendo,0,0,global.vol_sfx*0.6)
            x = tabuleiro.x + 32 * tabuleiro.jogador_x
        }
    }
}
else {
    move_dir = 0
}
}
if move_dir != 0 {
    move_delay -= 1
    if move_delay <= 0 {
        if move_dir == -1 and xx > 0 and tabuleiro.tabuleiro[yy_check][xx-1] == 0 {
            tabuleiro.jogador_x = xx - 1
			
        }
        else if move_dir == 1 and xx < tabuleiro.colunas - 1 and tabuleiro.tabuleiro[max(yy2,0)][xx+1] == 0 {
            tabuleiro.jogador_x = xx + 1
        }
        x = tabuleiro.x + 32 * tabuleiro.jogador_x
        move_delay = velocidade_repeticao
    }
}


if bateu {
    y = tabuleiro.y + (yy-2)*32
}

x = tabuleiro.x + 32 * tabuleiro.jogador_x

if y > tabuleiro.y + 32*10 and bateu == false {
    y = tabuleiro.y + 32*10
    bateu = true
    alarm[3] = 1
}

var rel_y = y - tabuleiro.y

var meio_bloco = ((rel_y & 15) == 0) and ((rel_y & 31) != 0)

if meio_bloco {
    var xxx = floor((x - tabuleiro.x)/32)
    var yyy = floor(rel_y/32) + 2

    if xxx >= 0 and xxx < tabuleiro.colunas {
        if yyy + 1 >= 0 and yyy + 1 < tabuleiro.linhas {
            if tabuleiro.tabuleiro[yyy+1][xxx] != 0 {
                y -= 16
                bateu = true
                alarm[3] = 1
            }
        }
    }
}