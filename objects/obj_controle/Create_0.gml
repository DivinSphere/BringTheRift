

global.novo_placar=false
draw_set_colour(c_white)

depth = 30
randomize()


global.finalizado = false

estado_select=0


if (room == rm_personagens)
{
    global.personagem_1 = 0
    global.personagem_2 = 0

    global.personagem_1_ok = false
    global.personagem_2_ok = false


if global.modo=="arcade"{
	global.tempo_segundos = 0
	global.tempo_minutos = 0
	global.vidas = 3
}


audio_sound_gain(global.musica_fundo,global.vol_musica,500)


}
if (room == rm_jogo or room=rm_jogo_infinito)
{
global.personagem_1_info=personagens(global.personagem_1)
global.personagem_2_info=personagens(global.personagem_2)



if global.dialogo_fundo>0
audio_sound_gain(global.dialogo_fundo,0,500)

if global.musica_fundo>0
audio_sound_gain(global.musica_fundo,0,500)

if global.batalha_fundo>0
audio_stop_sound(global.batalha_fundo)

global.batalha_fundo=audio_play_sound(snd_batalha_1,0,1,0)
audio_sound_gain(global.batalha_fundo,global.vol_sfx,500)


}

blink_j1 = 0
blink_j2 = 0