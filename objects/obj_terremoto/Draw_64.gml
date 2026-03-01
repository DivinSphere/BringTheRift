

var shake_esq = 0
var shake_dir = 0


var val = irandom_range(-intensidade, intensidade)
if (lado == 0) shake_esq = val
if (lado == 1) shake_dir = val

if room!=rm_jogo_infinito{
draw_surface_part(application_surface, 0, 0, room_width/2, room_height, shake_esq, shake_esq)
draw_surface_part(application_surface, room_width/2, 0, room_width/2, room_height, (room_width/2) + shake_dir, shake_dir)
}
else{
draw_surface_part(application_surface, 0, 0, room_width, room_height, shake_esq, shake_esq)
}