/// @DnDAction : YoYo Games.Drawing.Draw_Healthbar
/// @DnDVersion : 1
/// @DnDHash : 6788DE95
/// @DnDArgument : "x1" "20"
/// @DnDArgument : "y1" "20"
/// @DnDArgument : "x2" "220"
/// @DnDArgument : "y2" "40"
/// @DnDArgument : "direction" "1"
/// @DnDArgument : "value" "(timer/60.0) * 100 "
/// @DnDArgument : "backcol" "$FF7F3E22"
/// @DnDArgument : "barcol" "$FF000000"
/// @DnDArgument : "mincol" "$FFC8D0D4"
/// @DnDArgument : "maxcol" "$FFC8D0D4"
draw_healthbar(20, 20, 220, 40, (timer/60.0) * 100 , $FF7F3E22 & $FFFFFF, $FFC8D0D4 & $FFFFFF, $FFC8D0D4 & $FFFFFF, 1, (($FF7F3E22>>24) != 0), (($FF000000>>24) != 0));