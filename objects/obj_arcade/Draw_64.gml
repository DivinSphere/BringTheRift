



gpu_set_fog(1,c_black,0,0)
draw_sprite(sprite_index,image_index,x+3,y+3)
gpu_set_fog(0,c_black,0,0)

draw_self()

draw_set_font(fnt_txt)
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var cx = x

var _min_txt = (global.tempo_minutos < 10 ? "0" : "") + string(global.tempo_minutos);
var _seg_txt = (global.tempo_segundos < 10 ? "0" : "") + string(global.tempo_segundos);
var texto_tempo = _min_txt + ":" + _seg_txt;

draw_set_color(c_white);

draw_text(cx, y+25-4, "TEMPO");
draw_text(cx, y+42-5, texto_tempo);


if (room == rm_jogo_infinito) {
    var _pontos = global.infinito_score[global.submodo_infinito]
    var _score_txt = string_replace_all(string_format(_pontos, 4, 0), " ", "0")

	
draw_text(cx, y+25-4+60, "TOP");
draw_text(cx, y+42-5+60, _score_txt);
    draw_set_color(c_white);
	
	
	
	
var divisor = -1;
if (global.poderes == 1 && global.rift == 0) divisor = 6
else if (global.poderes == 0 && global.rift == 1) divisor = 7
else if (global.poderes == 1 && global.rift == 1) divisor = 5


if (obj_tabuleiro.pecas_jogadas >= 60) divisor -= 1
if (obj_tabuleiro.pecas_jogadas >= 100) divisor -= 1


var proxima_subida = (floor(obj_tabuleiro.pecas_jogadas / divisor) + 1) * divisor
var faltam = proxima_subida - obj_tabuleiro.pecas_jogadas
        
draw_text(cx, y+25-4+60+60, "SUBIR")
if divisor==-1
draw_text(cx, y+42-5+60+60, "---")
else
draw_text(cx, y+42-5+60+60, faltam)


	
}



var yy_vidas = y+100
var espacamento = 20
var largura_total = (2) * espacamento
var start_x = cx - (largura_total / 2)

if global.modo=="arcade"{
draw_text(cx, yy_vidas-20, "VIDAS")

draw_text(cx, y+25-4+122, "LUTA")

draw_text(cx, y+25-4+122+16, string(global.lutas) + "/" + string(global.combates))
	
	
for (var i = 0; i < 3; i++) {
    draw_sprite_ext(spr_vida_icone, 1, start_x + (i * espacamento), yy_vidas-2, 1, 1, 0, c_black, 0.5)
    
    if (i < global.vidas) {
        draw_sprite(spr_vida_icone, 0, start_x + (i * espacamento), yy_vidas-2)
    }
}
}


draw_set_halign(fa_left)
draw_set_valign(fa_top)