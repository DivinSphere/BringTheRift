image_speed = 0
image_index = perso

blink_j1 = false
blink_j2 = false

blink_alpha_j1 = 0
blink_alpha_j2 = 0

blink_timer_j1 = 0
blink_timer_j2 = 0

blink_count_j1 = 0
blink_count_j2 = 0

blink_max = 6
blink_interval = 3

function zerar_j1(){
    blink_j1 = false
    blink_alpha_j1 = 0
    blink_timer_j1 = 0
    blink_count_j1 = 0
}
function zerar_j2(){
    blink_j2 = false
    blink_alpha_j2 = 0
    blink_timer_j2 = 0
    blink_count_j2 = 0
}

zerar_j1()
zerar_j2()

personagens(perso)