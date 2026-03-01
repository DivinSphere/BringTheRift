var topo    = tabuleiro.y + 1
var base    = tabuleiro.y + tabuleiro.linhas * tamanho


var grid_x = (x - tabuleiro.x) div tamanho



if (grid_x >= 0 && grid_x < tabuleiro.colunas and global.rastro_peca) {
    var grid_y_base = clamp((y - tabuleiro.y) div tamanho + 2, 0, tabuleiro.linhas - 1);
    var yy = grid_y_base + 1

    while (yy < tabuleiro.linhas && tabuleiro.tabuleiro[yy][grid_x] == 0) {
        yy++
    }

    var destino_grid = yy - 1

    if (destino_grid >= grid_y_base && !global.finalizado) {
        var _mapa = [2, 0, 1];
        var _lista_cores = [c_red, #00AEF0, c_green, c_yellow, $A12BA5, $CBC0FF];

        var _id = tabuleiro.pecas[0][_mapa[tabuleiro.jogador_giro % 3]];
        var _cor = (_id > 0 && _id <= 6) ? _lista_cores[_id - 1] : c_white

        var draw_x = x + tamanho * 0.5
        var y_inicio = max(y + 80, tabuleiro.y - 16)
        var y_fim = tabuleiro.y + (destino_grid * tamanho)
        
        draw_set_alpha(0.6)
        
        for (var atual = y_inicio; atual < y_fim - 20; atual += 16) {
            draw_circle_colour(draw_x, atual + 32, 2, _cor, _cor, false)
        }

        var seta_y = y_fim + 8+16
        draw_set_alpha(0.8)
		draw_sprite_ext(spr_seta_pra_baixo,0,draw_x,seta_y,1,1,0,_cor,0.8)
        draw_set_alpha(1)
    }
}

var peca = tabuleiro.pecas[0]

var giro_atual = tabuleiro.jogador_giro
var b0, b1, b2

if (giro_atual == 0)      { b0 = peca[0]; b1 = peca[1]; b2 = peca[2] }
else if (giro_atual == 1) { b0 = peca[1]; b1 = peca[2]; b2 = peca[0] }
else                      { b0 = peca[2]; b1 = peca[0]; b2 = peca[1] }

var blocos = [b2, b0, b1, b2]

var limite_superior = y
var limite_inferior = y + (tamanho * 3)

for (var i = 0; i < 4; i++) {
    var draw_y = (y + (i - 1) * tamanho) + tabuleiro.anim_offset
    
    var render_y_inicio = max(draw_y, limite_superior, topo)
    var render_y_fim    = min(draw_y + tamanho, limite_inferior, base)

    if (render_y_fim > render_y_inicio) {
        var corte_y = render_y_inicio - draw_y;
        var altura_final = render_y_fim - render_y_inicio
        
        draw_sprite_part(tabuleiro.sprite_blocos,blocos[i],0,corte_y,tamanho,altura_final,x,render_y_inicio)
    }
}