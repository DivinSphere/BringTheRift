frame_counter++

if (frame_counter >= 60) {
	if global.finalizado==false
		global.tempo_segundos++
    frame_counter = 0
    
    if (global.tempo_segundos >= 60) {
        global.tempo_minutos++
        global.tempo_segundos = 0
    }
}
