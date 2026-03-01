for (var i = 0; i < colunas; i++) {
    for (var j = 0; j < linhas; j++) {
        
        var distancia_do_meio = abs(i - coluna_meio)
        
        var momento_quadrado = (distancia_do_meio * atraso_base) + caos[i][j]

        var alpha = 1 - (progresso - momento_quadrado) * 0.25
        alpha = clamp(alpha, 0, 1)
        
        if (alpha > 0) {
            var x1 = i * tamanho_grid
            var y1 = j * tamanho_grid
            
            var tamanho_animado = (tamanho_grid / 2) * alpha
            var cx = x1 + (tamanho_grid / 2)
            var cy = y1 + (tamanho_grid / 2)
            
            draw_set_alpha(alpha)
            
			var cor = (i < coluna_meio) ? merge_colour(global.temas_cores[global.tema][1],c_black,0.82) : merge_colour(global.temas_cores[global.tema][0],c_black,0.82) 


            draw_rectangle_colour(cx - tamanho_animado, cy - tamanho_animado,cx + tamanho_animado, cy + tamanho_animado,cor, cor, cor, cor, false)
        }
    }
}
draw_set_alpha(1)