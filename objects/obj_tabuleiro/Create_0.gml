



pecas_jogadas=0

voltar=0

jogador=0

nivel=global.nivel_2

if x<room_width/3{
	jogador=1
	nivel=global.nivel_1
	
}
if x>room_width/2 and global.qtd_jogadores==2{
	jogador=2
	
}

if room=rm_jogo_infinito
	jogador=1
	
jogador_x=0
jogador_giro=0










rift=0
rift_surface=-1;
rift_ativa=0
rifts_ativados=0

rift_x=x-2;
rift_y=y-2;
rift_w=196;
rift_h=420;



if x<room_width/2{
	if global.personagem_1==0
	global.personagem_1=irandom_range(1,sprite_get_number(spr_retratos)-4)
	
	
	
	personagem=global.personagem_1
	personagem_info=personagens(global.personagem_1,1)
}
else{
	if global.personagem_2==0
	global.personagem_2=irandom_range(1,sprite_get_number(spr_retratos)-4)
	
	
	personagem_info=personagens(global.personagem_2,1)
	personagem=global.personagem_2
}


if global.modo=="arcade" and x>room_width/2{

if global.combates<global.lutas{
global.capitulo=-2
room=rm_historia_final
}

global.personagem_2=global.batalhas[global.lutas-1]
personagem_info=personagens(global.personagem_2,1)
personagem=global.personagem_2

nivel=floor(global.dificuldade_arcade+(global.lutas/2))

}





if global.modo="vs"{
	nivel=global.dificuldade_vs
}

if global.modo="vs_cpu" and x>room_width/2{
	nivel=global.dificuldade_vs
}


if nivel>9
	nivel=9

anim_offset=0
esta_animando=false
vel_anim=8


sprite_blocos=spr_bloco

if global.tema_blocos==2{
sprite_blocos=spr_bloco_3	
}

if global.tema_blocos==3{
sprite_blocos=spr_bloco_4	
}

if global.tema_blocos==4{
sprite_blocos=spr_bloco_5	
}

if global.tema_blocos==5{
sprite_blocos=spr_bloco_6	
}

if global.tema_blocos==6{
sprite_blocos=spr_bloco_2	
}

filtro_shift=2



if global.filtro_rift=0.75{filtro_shift=-1}
if global.filtro_rift=1.25{filtro_shift=2.5}
if global.filtro_rift=1.5{filtro_shift=3}



ia_profundidade=1
ia_movimentos_analisados=18
ia_movimentos_simulacao=9
ia_chance_escolha_perfeita=1.0

ia_peso_pontos=100
ia_peso_quebra_grande=5000
ia_peso_perigo=10


ia_peso_altura=15            
ia_peso_buracos=800         
ia_peso_irregularidade=8 
ia_peso_topo=10000

ia_chance_habilidade=4

ia_peca_tripla=5
ia_peca_dupla=30

function configurar_ia_nivel(nivel) {
    ia_peso_quebra_grande=5000
    ia_profundidade=1

    switch(nivel) {
        case 1:
            ia_peca_tripla=2
            ia_peca_dupla=15
            ia_profundidade=0
            ia_movimentos_analisados=3
            ia_movimentos_simulacao=0
            ia_chance_escolha_perfeita=0.4
            ia_peso_perigo=5
            ia_peso_buracos=75
            ia_peso_pontos=12
			ia_chance_habilidade=4
            break

        case 2:
            ia_peca_tripla=4
            ia_peca_dupla=20
            ia_profundidade=0
            ia_movimentos_analisados=5
            ia_movimentos_simulacao=0
            ia_chance_escolha_perfeita=0.4
            ia_peso_perigo=7
            ia_peso_buracos=100
            ia_peso_pontos=15
			ia_chance_habilidade=4
            break

        case 3:
            ia_peca_tripla=5
            ia_peca_dupla=25
            ia_profundidade=1
            ia_movimentos_analisados=6
            ia_movimentos_simulacao=2
            ia_chance_escolha_perfeita=0.5
            ia_peso_perigo=10
            ia_peso_buracos=250
            ia_peso_pontos=40
			ia_chance_habilidade=3
            break

        case 4:
            ia_peca_tripla=6
            ia_peca_dupla=28
            ia_profundidade=1
            ia_movimentos_analisados=8
            ia_movimentos_simulacao=4
            ia_chance_escolha_perfeita=0.65
            ia_peso_perigo=15
            ia_peso_buracos=400
            ia_peso_pontos=80
			ia_chance_habilidade=3
            break

        case 5: 
            ia_peca_tripla=7
            ia_peca_dupla=30
            ia_profundidade=1
            ia_movimentos_analisados=10
            ia_movimentos_simulacao=5
            ia_chance_escolha_perfeita=0.8
            ia_peso_perigo=30
            ia_peso_buracos=600
            ia_peso_pontos=120
			ia_chance_habilidade=3
            break

        case 6:
            ia_peca_tripla=8
            ia_peca_dupla=32
            ia_profundidade=1
            ia_movimentos_analisados=14
            ia_movimentos_simulacao=6
            ia_chance_escolha_perfeita=0.85
            ia_peso_perigo=60
            ia_peso_buracos=1000
            ia_peso_pontos=180
			ia_chance_habilidade=2
            break

        case 7:
            ia_peca_tripla=9
            ia_peca_dupla=34
            ia_profundidade=2
            ia_movimentos_analisados=8
            ia_movimentos_simulacao=4
            ia_chance_escolha_perfeita=0.9
            ia_peso_perigo=120
            ia_peso_buracos=2000
            ia_peso_pontos=250
			ia_chance_habilidade=2
            break

        case 8:
            ia_peca_tripla=10
            ia_peca_dupla=36
            ia_profundidade=2
            ia_movimentos_analisados=9
            ia_movimentos_simulacao=5
            ia_chance_escolha_perfeita=0.95
            ia_peso_perigo=200
            ia_peso_buracos=4000
            ia_peso_pontos=400
            ia_peso_quebra_grande=10000
			ia_chance_habilidade=1
            break

        case 9:
            ia_peca_tripla=12
            ia_peca_dupla=38
            ia_profundidade=2
            ia_movimentos_analisados=10
            ia_movimentos_simulacao=5
            ia_chance_escolha_perfeita=1.0
            ia_peso_perigo=500
            ia_peso_buracos=10000
            ia_peso_pontos=800
            ia_peso_quebra_grande=20000
			ia_chance_habilidade=1
            break
    }
	

if (global.forca_ia < 1) {
    ia_movimentos_analisados = ceil(ia_movimentos_analisados * global.forca_ia);
    ia_movimentos_simulacao = ceil(ia_movimentos_simulacao * global.forca_ia);
}

ia_chance_escolha_perfeita = ceil(ia_chance_escolha_perfeita * global.forca_ia);
ia_peso_perigo             = ceil(ia_peso_perigo * global.forca_ia);
ia_peso_buracos            = ceil(ia_peso_buracos * global.forca_ia);
ia_peso_pontos             = ceil(ia_peso_pontos * global.forca_ia);
ia_peso_quebra_grande      = ceil(ia_peso_quebra_grande * global.forca_ia);
ia_chance_habilidade       = ceil(ia_chance_habilidade * global.forca_ia);
	
	
ia_base_peso_perigo      = ia_peso_perigo;
ia_base_peso_buracos     = ia_peso_buracos;
ia_base_peso_pontos      = ia_peso_pontos;
ia_base_peso_quebra      = ia_peso_quebra_grande;
ia_base_chance_perfeita  = ia_chance_escolha_perfeita;
    

ia_fadiga = 1.0;
	
	
	
}


//Sisteminha feito para que caso partidas fiquem muito longe, a chance do jogador de ganhar aumente
//28/02
function ia_atualizar_fadiga() {
	
	fadigar=0.005
	
	if nivel>3 		fadigar=0.0045
	if nivel>5 		fadigar=0.004
	if nivel>7 		fadigar=0.0035
	
	
    ia_fadiga = max(0.5, ia_fadiga - fadigar*global.fadigamento);
	ia_fadiga2 = max(0.5, ia_fadiga - fadigar*global.fadigamento/2);
    
	ia_peca_tripla=ceil(ia_peca_tripla * ia_fadiga2)
	ia_peca_dupla=ceil(ia_peca_dupla * ia_fadiga2)
			
	ia_movimentos_analisados=ceil(ia_movimentos_analisados * ia_fadiga2)
	ia_movimentos_simulacao=ceil(ia_movimentos_simulacao * ia_fadiga2)
		
		
    ia_peso_perigo         = ceil(ia_base_peso_perigo * ia_fadiga)
    ia_peso_buracos        = ceil(ia_base_peso_buracos * ia_fadiga)
    ia_peso_pontos         = ceil(ia_base_peso_pontos * ia_fadiga)
    ia_peso_quebra_grande  = ceil(ia_base_peso_quebra * ia_fadiga)
    ia_chance_escolha_perfeita = ia_base_chance_perfeita * ia_fadiga
}




configurar_ia_nivel(nivel)
	
	
	

game_over=false;
peca=0

if x<room_width
	alarm[0]=1


pow=0
pow_usada=0
pow_1=10
pow_2=10


coroa=false
placar=0
placar_antigo=0
jogadas=0



alturas=[]

num_pecas=4;
num_posicoes=3;


pecas=[];
for (var p=0; p < num_pecas; p++) {
    pecas[p]=[];
    for (var pos=0; pos < num_posicoes; pos++) {
        pecas[p][pos]=choose(1,2,3,4,5,6);
    }
}


linhas=13
colunas=6


    tabuleiro=array_create(linhas)

    for (var yy=0; yy < linhas; yy++)
    {
        tabuleiro[yy]=array_create(colunas, 0)
    }



tabuleiro=calcular_pontos(tabuleiro)[0]

destruir_denovo=false

melhor_pontuacao=-1;
melhor_pos=0;
melhor_giro=0;

calcular_melhor()
alturas=calcular_alturas(tabuleiro);


em_destruicao=false;
chain_bonus=0;
marca_atual=[];