event_inherited()

on_enter = function(this) {
	scr_play_sound(choose(snd_player_hurt_1, snd_player_hurt_2))
	
	if(SaveHandler.file.current_level == room) global.SEND_TO_CHECKPOINT = true
	
	room_restart()
}