function impact_frame(duration){
	
	static WHITEN_EFFECT = __get_whiten_fx()
	static DARKEN_EFFECT = __get_darken_fx()
	
	
	if(
		array_contains(
			[
				room_level_4_entrance,
				room_level_4_1,
				room_level_4_2,
				room_level_4_3,
				room_level_4_4,
			],
			room
		)
	) {
		return new ParallelCombinedAnimation([
			new WaitAnimation(duration),
			new PlaySpriteAnimation(spr_impact_frame, 1),
			new BaseAnimation(
				function() {
				},
				function() {
					return true
				},
				function() {
					layer_set_fx("Background", impact_frame.WHITEN_EFFECT)
					layer_clear_fx("Instances")
					layer_clear_fx("Player")
				},
				function() {
					layer_clear_fx("Background")
					layer_set_fx("Instances", impact_frame.DARKEN_EFFECT)
					layer_set_fx("Player", impact_frame.DARKEN_EFFECT)
				}
			)
		])
	}
	
	return new ParallelCombinedAnimation([
		new WaitAnimation(duration),
		new PlaySpriteAnimation(spr_impact_frame, 1),
		new BaseAnimation(
			function() {
			},
			function() {
				return true
			},
			function() {
				layer_set_fx("Instances", impact_frame.DARKEN_EFFECT)
				layer_set_fx("Player", impact_frame.DARKEN_EFFECT)
				layer_set_fx("Background", impact_frame.WHITEN_EFFECT)
			},
			function() {
				layer_clear_fx("Instances")
				layer_clear_fx("Player")
				layer_clear_fx("Background")
			}
		)
	])
}