

if game_over == false and global.finalizado==false
{

alarm[0]=20

if peca=0 and em_destruicao==false{
	
if destruir_denovo{
	
	destruir_blocos(id,0)
	destruir_denovo=false
}else{


if jogador<=0
pow_usada = ia_usar_habilidade(tabuleiro);


nova_peca()

if jogador<=0{
ia_atualizar_fadiga()
calcular_melhor()
}


jogador_x=2
peca=instance_create_depth(x+32*3,y-32*3,depth-5,obj_peca)
peca.tabuleiro=id


alturas = calcular_alturas(tabuleiro);


}



}

}else{
	if peca>0 and instance_exists(peca) and global.finalizado==false instance_destroy(peca)
}