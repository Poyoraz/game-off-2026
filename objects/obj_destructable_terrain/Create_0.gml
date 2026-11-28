// Inherit the parent event
event_inherited();

transmit_momentum = method(self, function(momentum, vertical = false, type = TransmitMomentumType.COLLISION) {
	if(
		array_contains(
			[
				TransmitMomentumType.COLLISION,
				TransmitMomentumType.INTERRUPT_DASH,
				TransmitMomentumType.ATTACK,
				TransmitMomentumType.SHOCKWAVE
			],
			type 	
		)
		&& abs(momentum) > resistance
	) {
		scr_play_sound(
			choose(
				snd_rock_fall,
				snd_rock_fall_2
			)
		)
		
		alarm[0] = 1
	}
})