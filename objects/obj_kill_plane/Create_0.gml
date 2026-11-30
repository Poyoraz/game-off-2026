event_inherited()

on_enter = function(this) {
	scr_play_sound(choose(snd_player_hurt_1, snd_player_hurt_2))
	room_restart()
}