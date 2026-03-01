


if (!tabuleiro.rift_ativa) exit;

if (!surface_exists(rift_surface))
{
    rift_surface = surface_create(rift_w, rift_h)
}

surface_set_target(rift_surface)
draw_clear_alpha(c_black, 0)

draw_surface_part(application_surface,rift_x, rift_y,rift_w, rift_h,0, 0)

surface_reset_target()


draw_set_color(c_black)
draw_rectangle(rift_x, rift_y, rift_x + rift_w, rift_y + rift_h, false)

shader_set(sh_rift)
shader_set_uniform_f(shader_get_uniform(sh_rift, "shift"), tabuleiro.filtro_shift)
shader_set_uniform_f(shader_get_uniform(sh_rift, "intensity"), global.filtro_rift);

draw_surface_ext(rift_surface,rift_x,rift_y + rift_h,1,-1,0,c_white,1)

shader_reset()



var rival = noone;

with (obj_hud)
{
    if (tabuleiro.id != other.tabuleiro)
    {
        rival = id;
    }
}



if (rival != noone and tabuleiro.personagem==7 and tabuleiro.rift_ativa)
{
	xx=rival.x-1
	yy=rival.y-1

    draw_rectangle_color(xx+38, yy+138,xx+78,yy+242,c_black,c_black,c_black,c_black,0)
}






