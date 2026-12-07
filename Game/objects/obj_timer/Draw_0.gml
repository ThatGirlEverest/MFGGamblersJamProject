draw_healthbar(448, 32, 1440, 96, (timer/60.0) * 100 , $FF7F3E22 & $FFFFFF, $FFC8D0D4 & $FFFFFF, $FFC8D0D4 & $FFFFFF, 1, (($FF7F3E22>>24) != 0), (($FF000000>>24) != 0));
draw_set_font(TitleFont)
draw_text_transformed(1472,32,string_concat("CPU Usage: ",global.cpuusage,"%"),0.25,0.25,0)
draw_text_transformed(1472,128,string_concat("CPU Temp: ",global.cputemp,"°C"),0.25,0.25,0)