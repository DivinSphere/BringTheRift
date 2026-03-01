
if (tabuleiro.jogador == 0)
{

    tempo = tempo_inicial/(1+tabuleiro.nivel/3);

    var col  = tabuleiro.jogador_x;
    var dest = tabuleiro.melhor_pos;

    var novo_tempo = movimento;

    linhas  = tabuleiro.linhas;
    colunas = tabuleiro.colunas;

    var alturas = calcular_alturas(tabuleiro.tabuleiro);
    var altura_max = 0;

    for (var i = 0; i < array_length(alturas); i++)
    {
        if (alturas[i] > altura_max)
            altura_max = alturas[i];
    }


    var modo_panico = (altura_max >= 10);


    var fator_velocidade = 1;
    if (modo_panico)
        fator_velocidade = 3;

    var yy_base = ceil((y - tabuleiro.y) / 32) + 2;

    if (yy_base >= 0 and yy_base < linhas)
    {
        if (col != dest and !bateu)
        {
            var dir = sign(dest - col);
            var caminho_livre = true;
            var nova_coluna = col + dir;

            if (nova_coluna < 0 || nova_coluna >= colunas)
            {
                caminho_livre = false;
            }
            else
            {
                for (var i = 0; i < 3; i++)
                {
                    var linha_check = yy_base + i;

                    if (linha_check >= 0 and linha_check < linhas)
                    {
                        if (tabuleiro.tabuleiro[linha_check][nova_coluna] != 0)
                        {
                            caminho_livre = false;
                            break;
                        }
                    }
                }
            }

            if (caminho_livre)
            {
                tabuleiro.jogador_x = nova_coluna;
				audio_play_sound(snd_peca_movendo,0,0,global.vol_sfx*0.6)
            }
            else
            {
                novo_tempo = movimento * 0.4;
            }
        }
        else if (tabuleiro.jogador_giro != tabuleiro.melhor_giro 
                 and tabuleiro.jogador_x == dest)
        {


	if tabuleiro.esta_animando=false{
	    tabuleiro.esta_animando = true;
	    tabuleiro.anim_offset = 0;
	}



        }
        else
        {
            tempo = tempo_inicial/(6+tabuleiro.nivel);
        }
    }

    alarm[2] = (novo_tempo/(1+tabuleiro.nivel/3)) / fator_velocidade;
}
else
{
    alarm[2] = movimento/(1+tabuleiro.nivel/3);
}