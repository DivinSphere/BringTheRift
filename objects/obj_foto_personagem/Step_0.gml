
if (blink_j1){
    blink_timer_j1++
    if (blink_timer_j1 >= blink_interval){
        blink_timer_j1 = 0
        blink_alpha_j1 = 1 - blink_alpha_j1
        if (blink_alpha_j1 == 0) blink_count_j1++
        if (blink_count_j1 >= blink_max) zerar_j1()
    }
}

if (blink_j2){
    blink_timer_j2++
    if (blink_timer_j2 >= blink_interval){
        blink_timer_j2 = 0
        blink_alpha_j2 = 1 - blink_alpha_j2
        if (blink_alpha_j2 == 0) blink_count_j2++
        if (blink_count_j2 >= blink_max) zerar_j2()
    }
}