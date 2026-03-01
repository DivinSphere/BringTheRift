 

teclas(1)

var p1_setas = TC_SETAS_TXT
var p1_p1 = TC_PW1_LETRA
var p1_p2 = TC_PW2_LETRA

if !instance_exists(eff_transicao_sumindo)
if (TC_PW1 or TC_PAUSE or TC_PW2) {
    room_goto(rm_inicial)
}

if (TC_DIR or TC_BAI) {
	pagina_atual++
	audio_play_sound(snd_menu,0,0,global.vol_sfx)
    if (pagina_atual > total_paginas - 1)pagina_atual=0
}
if (TC_ESQ or TC_CIM) {
	 pagina_atual--
	 audio_play_sound(snd_menu,0,0,global.vol_sfx)
    if (pagina_atual < 0)
	pagina_atual = total_paginas-1
}

teclas(2)

var p2_setas = TC_SETAS_TXT
var p2_p1 = TC_PW1_LETRA
var p2_p2 = TC_PW2_LETRA