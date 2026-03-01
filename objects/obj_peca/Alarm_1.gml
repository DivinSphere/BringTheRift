alarm[1] = 1.5;

if (tabuleiro.jogador > 0)
if (
    (
        (tabuleiro.TC_BAI_LOOP && (!tabuleiro.rift_ativa || !global.rift_inverte)) ||
        (tabuleiro.TC_CIM_LOOP && tabuleiro.rift_ativa && global.rift_inverte)
    )
    && !bateu
)
{
    var max_linhas = array_length(tabuleiro.tabuleiro);

    if (yy < 0) yy = 0;

    if (yy >= max_linhas - 1)
    {
        bateu = true;
        alarm[3] = 1;
    }
    else
    {
        var colidiu = false;
        if (yy + 1 >= 0 && yy + 1 < max_linhas && xx >= 0) 
        {
            var linha_alvo = tabuleiro.tabuleiro[yy + 1];
            if (xx < array_length(linha_alvo)) 
            {
                if (linha_alvo[xx] != 0) {
                    colidiu = true;
                }
            }
        }

        if (colidiu)
        {
            if (yy + 1 < 3 && !tabuleiro.game_over && !global.finalizado)
            {
                tabuleiro.game_over = true;
                tabuleiro.alarm[5] = 1;
                obj_controle.alarm[0] = 70;
                instance_create_depth(x, y, depth, obj_terremoto);
                global.finalizado = true;
            }

            bateu = true;
            alarm[3] = 1;
        }
        else
        {
            y += 16;
            yy += 1;
        }
    }
}