if(instance_exists(bashing)) {
	var _dir = point_direction(x, y, mouse_x, mouse_y)
	
	bash(_dir)

	return;
}

if(scr_hook_head_attached()) {
	var _grapple_pos = get_hook_pos()
	
	var _x = _grapple_pos[0],
		_y = _grapple_pos[1]
	
	var _dir = point_direction(_x, _y, mouse_x, mouse_y)
	
	facing_left = mouse_x < x
	
	scr_play_sound(snd_grapple_fire)
	
	
	var hook = instance_create_layer(
		_x, 
		_y, 
		layer, 
		obj_hook, 
		{
			speed: 120,
			direction: _dir,
			image_angle: _dir
		}
	)
}