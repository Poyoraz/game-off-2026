if(level_state > 5) {
	height += fall_speed
	
	if(level_state < 18) {
		fx_set_parameter(blur_layer_fx, "g_LinearBlurVector", [0, sin_oscillate(
			-4,
			0,
			1
		)])
	}
	
	var _start = 1546 - (height mod 1024)
	
	for (var i = 0; i < 5; ++i) {
	    draw_sprite_stretched(
			spr_level_3_9slice_reinforced,
			-1,
			384,
			_start + i*1024,
			1536,
			1024
		)
	    draw_sprite_stretched(
			spr_level_3_9slice_reinforced,
			-1,
			5376,
			_start + i*1024,
			1024,
			1024
		)
	}
}