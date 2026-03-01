for (var i = 0; i < colunas; i++) {
    for (var j = 0; j < linhas; j++) {
        
        var distancia_do_meio = abs(i - coluna_meio)
        var distancia_invertida = (coluna_meio) - distancia_do_meio
        
        var momento_quadrado = (distancia_invertida * atraso_base) + caos[i][j]

        var alpha = (progresso - momento_quadrado) * 0.2
        alpha = clamp(alpha, 0, 1)
        
        if (alpha > 0) {
            var x1 = i * tamanho_grid
            var y1 = j * tamanho_grid
            
            var tamanho_animado = (tamanho_grid / 2) * alpha
            var cx = x1 + (tamanho_grid / 2)
            var cy = y1 + (tamanho_grid / 2)
            
            var cor = (i < coluna_meio) ? 
            merge_colour(global.temas_cores[global.tema][1], c_black, 0.82):merge_colour(global.temas_cores[global.tema][0], c_black, 0.82)

            draw_set_alpha(alpha)
            draw_rectangle_colour(cx - tamanho_animado, cy - tamanho_animado,cx + tamanho_animado, cy + tamanho_animado,cor, cor, cor, cor, false)
        }
    }
}
draw_set_alpha(1)