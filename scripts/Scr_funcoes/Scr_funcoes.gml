
//função para fazer a IA utilizar os poderes do suporte e de ataque dela
function ia_usar_habilidade(tabu) {
    var alturas = calcular_alturas(tabu);
    var altura_max = 0;
    var altura_min = linhas;

    for (var i = 0; i < array_length(alturas); i++) {
        if (alturas[i] > altura_max) altura_max = alturas[i];
        if (alturas[i] < altura_min) altura_min = alturas[i];
    }

    var chance = random(ia_chance_habilidade)

    if (altura_max >= linhas - 3 and pow >= pow_1) {
        if (chance < 0.8) return 1
        else return 0
    }
    else if (altura_max <= 4 and pow >= pow_2) {
        if (chance < 0.8) return 2
        else return 0;
    }
    else {
        var opcoes = [];
        if (pow >= pow_1) array_push(opcoes, 1)
        if (pow >= pow_2) array_push(opcoes, 2)
        array_push(opcoes, 0)
        return opcoes[irandom(array_length(opcoes)-1)]
    }
}

//função para destruir blocos
function destruir_blocos(tabu, peca = true) {
    with(tabu) {
        if (peca == true)
            tabuleiro = add_peca(tabuleiro, pecas[0], jogador_giro, jogador_x);
        
        jogadas++;

        if (game_over == true) return;

        var resultado = marcar_blocos(tabuleiro);
        marca_atual = resultado[0];
        var marcados = resultado[1];

        if (marcados > 0) {
            for (var yy = 0; yy < linhas; yy++) {
                for (var xx = 0; xx < colunas; xx++) {
                    if (marca_atual[yy][xx]>0) {
                        for (var dy = -1; dy <= 1; dy++) {
                            for (var dx = -1; dx <= 1; dx++) {
                                var ny = yy + dy;
                                var nx = xx + dx;

                                if (ny >= 0 && ny < linhas && nx >= 0 && nx < colunas) {
                                    if (tabuleiro[ny][nx] == 8) {
                                        tabuleiro[ny][nx] = irandom_range(1, 6);
                                        instance_create_depth(x + (nx * 32), y + (ny * 32), depth - 20, obj_bloco_luz);
                                    }
                                }
                            }
                        }
                    }
                }
            }
			
            em_destruicao = true;
            chain_bonus = 0;
            criar_efeito_marcados(marca_atual);
            fase_destruicao = 0;
            alarm[2] = 20;
        } else {
            em_destruicao = false;
            alturas = calcular_alturas(tabuleiro);
        }
		
	if marcados>0
		audio_play_sound(snd_peca_quebrou,0,0,global.vol_sfx*(1+marcados/6))
    }

    if (peca == true)
        tabu.peca = 0;
}

//inverte os blocos do tabuleiro de cima pra baixo, habilidade do Raimundo
function inverter_tabuleiro_y(tabu) {
    var novo_tabu = variable_clone(tabu, 2);

    for (var xx = 0; xx < colunas; xx++) {
        var cores = [];
        var solidos = 0;

        for (var yy = 0; yy < linhas; yy++) {
            var v = tabu[yy][xx];
            if (v == -1) solidos++;
            else if (v > 0) array_push(cores, v);
        }

        for (var yy = 0; yy < linhas; yy++) {
            novo_tabu[yy][xx] = 0;
        }

        var yyy = linhas - 1;

        for (var i = 0; i < solidos and yyy >= 0; i++) {
            novo_tabu[yyy][xx] = -1;
            yyy--;
        }

        for (var i = 0; i < array_length(cores) and yyy >= 0; i++) {
            novo_tabu[yyy][xx] = cores[i];
            yyy--;
        }
    }

    return novo_tabu;
}

//embaralha aleatoriamente as peças do tabuleiro, habilidade de Iris
function embaralhar_tabuleiro(tabu) {
    
    var novo_tabu = variable_clone(tabu, 2);
    
    var lista = [];
    
    for (var yy = 0; yy < linhas; yy++) {
        for (var xx = 0; xx < colunas; xx++) {
            
            var v = tabu[yy][xx];
            
            if (v >= 1 && v <= 6) {
                array_push(lista, v);
            }
        }
    }
    
    for (var i = array_length(lista)-1; i > 0; i--) {
        var j = irandom(i);
        var temp = lista[i];
        lista[i] = lista[j];
        lista[j] = temp;
    }
    
    var index = 0;
    
    for (var yy = 0; yy < linhas; yy++) {
        for (var xx = 0; xx < colunas; xx++) {
            
            var v = tabu[yy][xx];
            
            if (v >= 1 && v <= 6) {
                novo_tabu[yy][xx] = lista[index];
				
				instance_create_depth(x + xx * 32, y + yy * 32, depth - 10, obj_bloco_luz)
                index++;
            }
        }
    }
    
    return novo_tabu;
}


//Converte um tipo de bloco no tabuleiro todo em outro tipo de bloco, habilidade de Shade
//Para destruir os blocos roxos
function converter_cor(tabu, cor_origem, cor_destino){
    var novo_tabu = variable_clone(tabu, 2)
    var eu = id

    for (var yy = 0; yy < linhas; yy++)
    {
        for (var xx = 0; xx < colunas; xx++)
        {
            if (novo_tabu[yy][xx] == cor_origem)
            {
                novo_tabu[yy][xx] = cor_destino;
                var efeito = instance_create_depth(
                    x + xx * 32,
                    y + yy * 32,
                    depth - 10,
                    obj_bloco_luz
                )

                with (efeito)
                {
                    tabuleiro = novo_tabu;
                    dono = eu;
                }
            }
        }
    }

    return novo_tabu;
}

//conterte um tipo de bloco aleatorio em outro bloco dependendo da quantidade, utilizado em diversas habilidades
function converter_blocos(tabu, quantidade, bloco) {
    var novo_tabu = variable_clone(tabu, 2);
    var lista_pos = [];
    
    for (var yy = 0; yy < linhas; yy++) {
        for (var xx = 0; xx < colunas; xx++) {
            var v = tabu[yy][xx];
            if (v >= 1 && v <= 6 && v != bloco) {
                array_push(lista_pos, [yy, xx]);
            }
        }
    }
    
    var total = array_length(lista_pos);
    if (total == 0) return novo_tabu;
    
    quantidade = clamp(quantidade, 0, total);
    for (var i = total - 1; i > 0; i--) {
        var j = irandom(i);
        var temp = lista_pos[i];
        lista_pos[i] = lista_pos[j];
        lista_pos[j] = temp;
    }
    
    var eu = id; 

    for (var i = 0; i < quantidade; i++) {
        var pos = lista_pos[i];
        var _yy = pos[0];
        var _xx = pos[1];
        
        novo_tabu[_yy][_xx] = bloco;
        
        var efeito = instance_create_depth(x + _xx * 32, y + _yy * 32, depth - 10, obj_bloco_luz);
        
        with(efeito) {
            tabuleiro = novo_tabu; 
            dono = eu;
        }
    }
    
    if (instance_exists(peca) and peca>0) {
        with (peca) {
			destruir_peca(1); 

        }
    }
    
    return novo_tabu;
}

//gera uma peça nova aleatoriamente seguindo algumas métricas
function nova_peca() {

    function gerar_peca() {
        var tipo = irandom_range(1, 100);
        var p = [];

        if rift_ativa && personagem_info[4] == 1 {
            tipo = ia_peca_tripla + ia_peca_dupla;
        }

        if (tipo <= ia_peca_tripla) {
            var val = irandom_range(1, 6);
            p = [val, val, val];
        } 
        else if (tipo <= (ia_peca_tripla + ia_peca_dupla)) {
            var val1 = irandom_range(1, 6);
            var val2;
            do { val2 = irandom_range(1, 6); } until (val2 != val1);

            var pos_diff = irandom_range(0, 2);
            if (pos_diff == 0)      p = [val2, val1, val1];
            else if (pos_diff == 1) p = [val1, val2, val1];
            else                     p = [val1, val1, val2];
        } 
        else {
            var vals = [];
            while (array_length(vals) < 3) {
                var v = irandom_range(1, 6);
                if (!array_contains(vals, v)) array_push(vals, v);
            }
            p = vals;
        }
		
		if personagem_info[4]==6 and rift_ativa and choose(0,1){
			p[2]=10
		}

        return p;
    }


    if array_length(pecas) == 0 {
        for (var i = 0; i < 4; i++) {
            array_push(pecas, gerar_peca());
        }
    } 

    else {
        array_delete(pecas, 0, 1);
        array_push(pecas, gerar_peca());
    }

    jogador_giro = 0;
}

//Passo em cadeia de destruição
function passo_destruicao() {
	switch (fase_destruicao) {
		case 0:
			var res = destruir_marcados(tabuleiro, marca_atual)
			tabuleiro = res[0]
			var pontos = res[1]
			placar += ceil(pontos * (1 + chain_bonus * 0.5));
			chain_bonus++
			fase_destruicao = 1
			alarm[2] = 20
		break

		case 1:
			tabuleiro = aplicar_gravidade(tabuleiro)
			fase_destruicao = 2
			alarm[2] = 10
		break

		case 2:
			var resultado = marcar_blocos(tabuleiro)
			marca_atual = resultado[0]
			var marcados = resultado[1]

			if (marcados > 0) {
				audio_play_sound(snd_peca_quebrou,0,0,global.vol_sfx*(1+marcados/6),0,1+chain_bonus/4)
				criar_efeito_marcados(marca_atual)
				fase_destruicao = 0
				alarm[2] = 20
			} else {
				em_destruicao = false
				alturas = calcular_alturas(tabuleiro)
			}
		break
	}
}

//marca os blocos para serem destruidos
function marcar_blocos(tabu) {
	var marca = []
	var marcados = 0

	for (var yy = 0; yy < linhas; yy++) {
		marca[yy] = []
		for (var xx = 0; xx < colunas; xx++) {
			marca[yy][xx] = 0
		}
	}

	for (var yy = 0; yy < linhas; yy++) {
		for (var xx = 0; xx < colunas; xx++) {

			var num = tabu[yy][xx]
			if (num <= 0||num==8) continue


			//Bolha ou Sombra
            if (num == 9||num == 11) {
                if (!marca[yy][xx] ) {marca[yy][xx] = 2 marcados++ }
				continue
            }
			//Bomba
if (num == 10 && tabu[yy][xx] >= 0) {
    if (!marca[yy][xx] && tabu[yy][xx] >= 0) { marca[yy][xx] = 2; marcados++; }
    if (yy - 1 >= 0 && !marca[yy-1][xx] && tabu[yy-1][xx] >= 0) { marca[yy-1][xx] = 2; marcados++; }
    if (yy + 1 < linhas && !marca[yy+1][xx] && tabu[yy+1][xx] >= 0) { marca[yy+1][xx] = 2; marcados++; }
    if (xx - 1 >= 0 && !marca[yy][xx-1] && tabu[yy][xx-1] >= 0) { marca[yy][xx-1] = 2; marcados++; }
    if (xx + 1 < colunas && !marca[yy][xx+1] && tabu[yy][xx+1] >= 0) { marca[yy][xx+1] = 2; marcados++; }
    
    continue;
}


			
			if ((xx == 0 || tabu[yy][xx-1] != num)) {
				var len = 1
				var zz = xx + 1
				while (zz < colunas and tabu[yy][zz] == num) { len++; zz++ }
				if (len >= 3) {
					for (var k = 0; k < len; k++) {
						if (!marca[yy][xx+k]) { marca[yy][xx+k] = 1; marcados++ }
					}
				}
			}

			if ((yy == 0 || tabu[yy-1][xx] != num)) {
				var len = 1
				var zz = yy + 1
				while (zz < linhas and tabu[zz][xx] == num) { len++; zz++ }
				if (len >= 3) {
					for (var k = 0; k < len; k++) {
						if (!marca[yy+k][xx]) { marca[yy+k][xx] = 1; marcados++ }
					}
				}
			}

			if ((yy == 0 || xx == 0 || tabu[yy-1][xx-1] != num)) {
				var len = 1
				var zz = 1
				while (yy+zz < linhas and xx+zz < colunas and tabu[yy+zz][xx+zz] == num) { len++; zz++ }
				if (len >= 3) {
					for (var k = 0; k < len; k++) {
						if (!marca[yy+k][xx+k]) { marca[yy+k][xx+k] = 1; marcados++ }
					}
				}
			}

			if ((yy == 0 || xx == colunas-1 || tabu[yy-1][xx+1] != num)) {
				var len = 1
				var zz = 1
				while (yy+zz < linhas and xx-zz >= 0 and tabu[yy+zz][xx-zz] == num) { len++; zz++ }
				if (len >= 3) {
					for (var k = 0; k < len; k++) {
						if (!marca[yy+k][xx-k]) { marca[yy+k][xx-k] = 1; marcados++ }
					}
				}
			}
		}
	}

	return [marca, marcados]
}

//cria luzinha nos blocos destruidos
function criar_efeito_marcados(marca) {
	for (var yy = 0; yy < linhas; yy++) {
		for (var xx = 0; xx < colunas; xx++) {
			if (marca[yy][xx]>0) {
				var bx = xx * 32
				var by = yy * 32
				var obj=instance_create_depth(x + bx, y + by, depth - 10, obj_destruir)
				obj.cor=tabuleiro[yy][xx]
				obj.sprite_index=sprite_blocos
				obj.image_index=obj.cor
				
				adicionar=ceil(1 * (1 + chain_bonus * 0.5+ rift_ativa * 0.5));
				if marca[yy][xx]==2{
					adicionar=ceil(adicionar/2)
				}
				if coroa adicionar*=1.2
				pow+=adicionar
				
			}
		}
	}
}

//destroi os blocos que foram marcados
function destruir_marcados(tabu, marca) {
	var pontos = 0

	for (var yy = 0; yy < linhas; yy++) {
		for (var xx = 0; xx < colunas; xx++) {
			if (marca[yy][xx]>0) {
				tabu[yy][xx] = 0
				pontos += 2
			}
		}
	}

	return [tabu, pontos]
}

//aplica gravidades depois de destruir blocos
function aplicar_gravidade(tabu) {
	for (var xx = 0; xx < colunas; xx++) {
        var yyy = linhas - 1
     
        for (var read_y = linhas - 1; read_y >= 0; read_y--) {
            var val = tabu[read_y][xx]
            
            if (val != 0) {
                if (yyy == read_y) {
                    yyy--
                } else {
                    tabu[yyy][xx] = val;
                    tabu[read_y][xx] = 0
                    yyy--
                }
            }
        }
    }
	


	
	
    return tabu;
}

//sobe os tabuleiros, adicionando um tipo especifico de bloco
function subir_tabuleiro(tabuleiro, qtd, bloco = 0) {
    var novo = variable_clone(tabuleiro, 2); 

    if (qtd > 0) {
        for (var yy = 0; yy < linhas; yy++) {
            for (var xx = 0; xx < colunas; xx++) {
                if (yy + qtd < linhas) {
                    novo[yy][xx] = tabuleiro[yy + qtd][xx];
                } 
                else {
                    if (bloco == 0) {
                        novo[yy][xx] = -1;
                    } else {
                        var possivel;
                        repeat(50) {
                            possivel = irandom_range(1, 6);
                            var combo = false;

                            if (xx >= 2 and novo[yy][xx-1] == possivel and novo[yy][xx-2] == possivel) combo = true;
                            if (yy >= 2 and novo[yy-1][xx] == possivel and novo[yy-2][xx] == possivel) combo = true;
                            if (xx >= 2 and yy >= 2 and novo[yy-1][xx-1] == possivel and novo[yy-2][xx-2] == possivel) combo = true;
                            if (xx <= colunas-3 and yy >= 2 and novo[yy-1][xx+1] == possivel and novo[yy-2][xx+2] == possivel) combo = true;

                            if (!combo) break;
                        }
                        novo[yy][xx] = possivel;
                    }
                }
            }
        }
    }
    else if (qtd < 0) {
        var q = abs(qtd);
        for (var yy = linhas - 1; yy >= 0; yy--) {
            for (var xx = 0; xx < colunas; xx++) {
                if (yy - q >= 0) {
                    novo[yy][xx] = tabuleiro[yy - q][xx];
                } 
                else novo[yy][xx] = 0;
            }
        }
    }

    for (var xx = 0; xx < colunas; xx++) {

        var cores = [];
        var solidos = 0;

        for (var yy = 0; yy < linhas; yy++) {
            var v = novo[yy][xx];

            if (v == -1) solidos++;
            else if (v > 0) array_push(cores, v);
        }

        for (var yy = 0; yy < linhas; yy++) {
            novo[yy][xx] = 0;
        }

        var yyy = linhas - 1;

        for (var i = 0; i < solidos and yyy >= 0; i++) {
            novo[yyy][xx] = -1;
            yyy--;
        }

        for (var i = array_length(cores)-1; i >= 0 and yyy >= 0; i--) {
            novo[yyy][xx] = cores[i];
            yyy--;
        }
    }

    if (instance_exists(peca))
        peca.y -= qtd * 32; 
        
    return novo;
}

//calcular alturas do tabuleiro, super necessário para alguns calculos da IA
function calcular_alturas(tabu, coluna = -1)
{
    if (coluna != -1)
    {
        for (var yy = 0; yy < linhas; yy++)
        {
            if (tabu[yy][coluna] != 0)
                return linhas - yy
        }
        return 0
    }

    var alturas = array_create(colunas, 0)

    for (var xx = 0; xx < colunas; xx++)
    {
        for (var yy = 0; yy < linhas; yy++)
        {
            if (tabu[yy][xx] != 0)
            {
                alturas[xx] = linhas - yy
                break
            }
        }
    }

    return alturas
}

//Destroi o topo da coluna mais alta pela quantidade de blocos, habilidade da Lisa
function destruir_topo(tabu, qtd_destruir = 5) {
    var eu = id;
    
    var alturas = calcular_alturas(tabu);
    var maior_altura = -1;
    
    for (var i = 0; i < colunas; i++) {
        if (alturas[i] > maior_altura) {
            maior_altura = alturas[i];
        }
    }

    if (maior_altura <= 0) return tabu;

    var empate = [];
    for (var i = 0; i < colunas; i++) {
        if (alturas[i] == maior_altura) {
            array_push(empate, i);
        }
    }
    
    var col_alvo = empate[irandom(array_length(empate) - 1)];

    var contador = 0;

    for (var yy = 0; yy < linhas; yy++) {
        var val = tabu[yy][col_alvo];

        if (val > 0) {
            tabu[yy][col_alvo] = 0;
            
            var bx = col_alvo * 32;
            var by = yy * 32;
            var efeito = instance_create_depth(x + bx, y + by, depth - 10, obj_destruir);
            
            with (efeito) {
                cor = val;
                sprite_index = other.sprite_blocos;
                image_index = val;
                dono = eu;
            }
            
            instance_create_depth(x + bx, y + by, depth - 20, obj_bloco_luz);

            contador++;
            
            if (contador >= qtd_destruir) break;
        }
    }
    
}

//Adiciona uma peça no tabuleiro usando a peça, o giro e a coluna
function add_peca(tabuleiro, peca, giro, xx)
{
    var tabu = variable_clone(tabuleiro, 2)

    var p0 = peca[0]
    var p1 = peca[1]
    var p2 = peca[2]

    var g0, g1, g2

    switch (giro mod 3)
    {
        case 0: g0 = p0; g1 = p1; g2 = p2 break
        case 1: g0 = p1; g1 = p2; g2 = p0 break
        case 2: g0 = p2; g1 = p0; g2 = p1 break
    }

    var altura = calcular_alturas(tabuleiro, xx)
    var pos = linhas - altura - 1

    if (pos >= 0)     tabu[pos][xx]     = g2
    if (pos-1 >= 0)   tabu[pos-1][xx]   = g1
    if (pos-2 >= 0)   tabu[pos-2][xx]   = g0

    return tabu
}

//calcula os pontos
function calcular_pontos(tabuleiro, destruir=false) {
    var tabu = variable_clone(tabuleiro, 2);

    var resultado = marcar_blocos(tabu);
    var marca = resultado[0];
    var marcados = resultado[1];

    var pontos = 0;

    if (destruir) {
        for (var yy = 0; yy < linhas; yy++) {
            for (var xx = 0; xx < colunas; xx++) {
                if (marca[yy][xx]>0) {
                    var bx = xx * 32;
                    var by = yy * 32;
                    var obj = instance_create_depth(x + bx, y + by, depth - 10, obj_destruir);
                    obj.cor = tabu[yy][xx];
                    obj.sprite_index = sprite_blocos;
                    obj.image_index = obj.cor;

					adicionar=ceil(1 * (1 + chain_bonus * 0.5+ rift_ativa * 0.5));
					if marca[yy][xx]==2{
						adicionar=ceil(adicionar/2)
					}
					if coroa adicionar*=1.2
					pow+=adicionar
				
				
                    tabu[yy][xx] = 0;
                    pontos += 2;
                }
            }
        }
    } else {
        for (var yy = 0; yy < linhas; yy++)
            for (var xx = 0; xx < colunas; xx++)
                if (marca[yy][xx]>0) {
                    tabu[yy][xx] = 0;
                    pontos += 2;
                }

        tabu = aplicar_gravidade(tabu);

        var chain = 0;
        while (true) {
            resultado = marcar_blocos(tabu);
            marca = resultado[0];
            var qtd = resultado[1];
            if (qtd <= 0) break;

            var res = destruir_marcados(tabu, marca);
            tabu = res[0];
            pontos += res[1] * (1 + chain * 0.5);
            chain++;
            tabu = aplicar_gravidade(tabu);
        }
    }

    return [tabu, pontos, marcados];
}

//funcao para calcular a altura para a IA
function penalizar_altura(tabuleiro) {
    var alturas = calcular_alturas(tabuleiro);
    var altura_max = 0;
    var penalidade = 0;
    
    for (var i = 0; i < array_length(alturas); i++) {
        var h = alturas[i];
        if (h > altura_max) altura_max = h;
    }

    for (var i = 0; i < array_length(alturas); i++) {
        var h = alturas[i];
        if (h <= 1) {
            penalidade += 8 - h*3;
        }
    }

	if (altura_max >= 11) {
	    penalidade += 40 + (altura_max - 10) * 20;
	}
	else if (altura_max >= 9) {
	    penalidade += 20 + (altura_max - 8) * 8;
	}
	else if (altura_max >= 7) {
	    penalidade += (altura_max - 6) * 5;
	}
	else if (altura_max >= 5) {
	    penalidade += (altura_max - 4) * 2;
	}
    for (var i = 0; i < array_length(alturas); i++) {
        var h = alturas[i];
        if (h >= linhas*0.7) penalidade += (h - linhas*0.7);
    }


    return penalidade;
}

//avaliar o perigo do tabuleiro pela IA
function avaliar_perigo_tabuleiro(tabu) {
    var perigo_total = 0;
    var alturas = array_create(colunas, 0);

    for (var xx = 0; xx < colunas; xx++) {
        var altura_coluna = 0;
        var achou_bloco = false;
        var buracos_coluna = 0;

        for (var yy = 0; yy < linhas; yy++) {
            var val = tabu[yy][xx];
            if (val > 0) {
                if (!achou_bloco) {
                    achou_bloco = true;
                    altura_coluna = linhas - yy;
                }
            } else if (achou_bloco) {
                buracos_coluna++;
            }
        }
        
        alturas[xx] = altura_coluna;

        perigo_total += power(altura_coluna, 2) * ia_peso_altura;
        if (altura_coluna >= linhas - 1) perigo_total += ia_peso_topo;

        perigo_total += buracos_coluna * ia_peso_buracos;
    }

    for (var xx = 0; xx < colunas - 1; xx++) {
        perigo_total += abs(alturas[xx] - alturas[xx+1]) * ia_peso_irregularidade;
    }

    return perigo_total * ia_peso_perigo;
}

//funcao importante para a IA, basicamente faz parte do cérebro dela
function simular_jogada(tabuleiro, profundidade) {
    if (profundidade <= 0) return -avaliar_perigo_tabuleiro(tabuleiro);

    var melhor_score_futuro = -99999999;
    var movimentos = [];
    
    for (var pos = 0; pos < colunas; pos++) {
        for (var giro = 0; giro < 3; giro++) array_push(movimentos, [pos, giro]);
    }
    
    movimentos = array_shuffle(movimentos);

    var n_reduzido = ia_movimentos_simulacao;
    if (profundidade >= 2) {
        n_reduzido = max(2, floor(ia_movimentos_simulacao / 2)); 
    }
    
    var n = min(n_reduzido, array_length(movimentos));
    
    for (var i = 0; i < n; i++) {
        var m = movimentos[i];
        var tabu_temp = add_peca(tabuleiro, pecas[0], m[1], m[0]);
        
        if (!is_array(tabu_temp)) continue; 

        var res = calcular_pontos(tabu_temp, false);
        
        var score_atual = (res[1] * ia_peso_pontos) - avaliar_perigo_tabuleiro(res[0]);

        if (profundidade > 1) {
            score_atual += simular_jogada(res[0], profundidade - 1) * 0.5;
        }

        if (score_atual > melhor_score_futuro) {
            melhor_score_futuro = score_atual;
        }
    }

    return melhor_score_futuro;
}

//calcula a melhor jogada que a IA precisa fazer na rodada atual, usando diversos parametros colocados nela
function calcular_melhor() {
    melhor_pontuacao = -999999999;
    
    var lista_jogadas = [];
    var alturas_locais = calcular_alturas(tabuleiro);
    var altura_max = 0;
    for (var i = 0; i < array_length(alturas_locais); i++) {
        if (alturas_locais[i] > altura_max) altura_max = alturas_locais[i];
    }

    var profundidade_final = ia_profundidade;
    if (altura_max < 7) profundidade_final = min(profundidade_final, 1);
	
    var modo_emergencia = (altura_max >= linhas - 3);


    var todos_movimentos = [];
    for (var pos = 0; pos < colunas; pos++) {
        for (var giro = 0; giro < 3; giro++) array_push(todos_movimentos, [pos, giro]);
    }
    todos_movimentos = array_shuffle(todos_movimentos);
    
    var n_analise = min(ia_movimentos_analisados, array_length(todos_movimentos));

    for (var i = 0; i < n_analise; i++) {
        var m = todos_movimentos[i];
        var tabu_novo = add_peca(tabuleiro, pecas[0], m[1], m[0]);
        if (tabu_novo == -1) continue;

        var res = calcular_pontos(tabu_novo, false);
        var marcados = res[2];
        var score_jogada = 0;

        if (modo_emergencia) {
            if (marcados >= 9) score_jogada += ia_peso_quebra_grande;
            else if (marcados > 0) score_jogada += (marcados * ia_peso_pontos);
            score_jogada -= avaliar_perigo_tabuleiro(res[0]);
        } else {
            score_jogada += res[1] * ia_peso_pontos;
            if (marcados >= 9) score_jogada += ia_peso_quebra_grande;
            score_jogada -= avaliar_perigo_tabuleiro(res[0]);
            score_jogada += simular_jogada(res[0], profundidade_final);
        }

        array_push(lista_jogadas, {pos: m[0], giro: m[1], score: score_jogada});
    }

    array_sort(lista_jogadas, function(a, b) { return b.score - a.score; });


    var escolhida;
    if (random(1.0) <= ia_chance_escolha_perfeita || array_length(lista_jogadas) < 2) {
        escolhida = lista_jogadas[0];
    } else {
        var idx = irandom_range(1, min(2, array_length(lista_jogadas)-1));
        escolhida = lista_jogadas[idx];
    }

    melhor_pos = escolhida.pos;
    melhor_giro = escolhida.giro;
    melhor_pontuacao = escolhida.score;
}


