alarm[0] = tempo

var proxima_yy = yy + 1

if proxima_yy<0
	proxima_yy=0
	
if xx<0
xx=0
	
	
if (bateu == false) {

    if (proxima_yy >= 13 || tabuleiro.tabuleiro[proxima_yy][xx] != 0) {

        bateu = true
        alarm[3] = 1

        if (yy <= 1) and global.finalizado==false{
            tabuleiro.game_over = true
            tabuleiro.alarm[5] = true
			obj_controle.alarm[0]=70
			instance_create_depth(x,y,depth,obj_terremoto)
			global.finalizado=true
        }

    } else {
        y += 16
    }
}