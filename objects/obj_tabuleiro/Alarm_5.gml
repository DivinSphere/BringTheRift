

if tabuleiro[0][0]!=-1{
	audio_play_sound(snd_habilidade_ataque,0,0,global.vol_musica*0.8)
	tabuleiro=subir_tabuleiro(tabuleiro,1)
	alarm[5]=5
}
	