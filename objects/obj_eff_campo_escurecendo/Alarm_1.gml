

if global.modo=="arcade" and tipo==1 and x<room_width/2{
global.vidas--	
audio_play_sound(snd_perdeu_vida,0,0,global.vol_sfx)
obj_hud.dano=1
}