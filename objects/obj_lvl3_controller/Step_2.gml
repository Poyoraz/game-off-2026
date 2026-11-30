with(obj_enemy) {
	if(y > 5000) { 
		
		run_headless_animation(
			new LinearCombinedAnimation([
			  new RunFunctionAnimation(function() {
			    audio_play_sound_at(
					snd_metal_stomp,
					x,
					y,
					depth,
					100, 
					300, 
					1,
					false,
					1
				)
			  }),
			  impact_frame(15)
			]),
			0,
			-500,
			-999
		)
		
		instance_destroy()
	}
}

with(obj_enemy_flying) {
	show_debug_message(y)
	if(y < 1760 && current_state != EnemyStates.PRE_FLIGHT ) { 
		scr_change_enemy_state(EnemyStates.PRE_FLIGHT)
	}
}