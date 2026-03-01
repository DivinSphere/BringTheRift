

x += vel_x
y += vel_y

vel_y += grav

life--


image_alpha-=0.01


if life <= 0 or x<instance_nearest(x,y,obj_tabuleiro).x or x>instance_nearest(x,y,obj_tabuleiro).x+191 or y<instance_nearest(x,y,obj_tabuleiro).y
    instance_destroy()
	