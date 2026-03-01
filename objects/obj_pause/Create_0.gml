
pausado = false
selecionado = 0
opcoes = ["Continuar", "Reiniciar", "Sair"]


if global.modo=="arcade"{
	opcoes = ["Continuar", "Começar do zero", "Sair"]
}

if global.modo=="historia" and room=rm_jogo{
	opcoes = ["Continuar", "Reiniciar","Pular Batalha", "Sair"]
}

opcoes_escala = array_create(array_length(opcoes), 1)

depth=-100