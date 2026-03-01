



if tipo==2{
	


if x<room_width/2
	global.vitorias_1++
else
	global.vitorias_2++
	
if global.modo=="historia"{
	if x<room_width/2{
		global.lutas++
		room=rm_dialogo
	}
	else{
		room=rm_jogo
	}
	
}

if global.modo=="vs" or global.modo=="vs_cpu"{
	room=rm_personagens
	
}



if global.modo=="arcade"{
	if global.vidas<=0{
		global.capitulo=-2
		room=rm_historia_final
	}
	else if x<room_width/2{
		global.lutas++
		room=rm_jogo
	}
	else{
		room=rm_jogo
	}
	
}

	
	
	
	
}

if room=rm_jogo_infinito{
	
	

	
	
	room=rm_inicial
}