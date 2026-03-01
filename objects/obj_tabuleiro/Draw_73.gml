
if (!rift_ativa) exit;

draw_sprite_ext(spr_divisao_tabuleiro, floor((current_time / 40) mod sprite_get_number(spr_divisao_tabuleiro)), x, y, 1, 13, 0, c_white, 1)
draw_sprite_ext(spr_divisao_tabuleiro, floor((current_time / 40) mod sprite_get_number(spr_divisao_tabuleiro)), x + 32 * 6, y, -1, 13, 0, c_white, 1)

if (!surface_exists(rift_surface)) {rift_surface = surface_create(rift_w, rift_h)}

surface_set_target(rift_surface)
draw_clear_alpha(c_black, 0)
draw_surface_part(application_surface, rift_x, rift_y, rift_w, rift_h, 0, 0)
surface_reset_target()

draw_set_color(c_black)
draw_rectangle(rift_x, rift_y, rift_x + rift_w, rift_y + rift_h, false)

shader_set(sh_rift)
shader_set_uniform_f(shader_get_uniform(sh_rift, "shift"), filtro_shift)
shader_set_uniform_f(shader_get_uniform(sh_rift, "intensity"), global.filtro_rift);


if (global.rift_inverte) {draw_surface_ext(rift_surface, rift_x, rift_y + rift_h, 1, -1, 0, c_white, 1)}
else {draw_surface_ext(rift_surface, rift_x, rift_y, 1, 1, 0, c_white, 1)}

shader_reset();