if dano>0
	dano-=0.05

if pow<tabuleiro.pow	
	pow+=0.5
	
if pow>tabuleiro.pow
	pow-=0.5
	
tempo += 0.1
subida_descida = sin(tempo) * 2;

