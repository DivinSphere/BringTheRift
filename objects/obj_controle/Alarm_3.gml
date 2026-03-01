

if global.personagem_1_ok==true{
	
	
if global.modo="historia"
room=rm_dialogo
if global.modo="arcade"{
	
var qtd = sprite_get_number(spr_retratos)-4;
global.batalhas = [];
for (var i = 1; i <= qtd; i++) array_push(global.batalhas, i);
array_sort(global.batalhas, function(a,b) { return choose(-1,1); });

array_push(global.batalhas,1)

room=rm_jogo


}


}