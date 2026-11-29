var _dir = point_direction(x, y, mouse_x, mouse_y)

if(instance_exists(bashing)) {
	bash(_dir)

	return;
}

if(scr_hook_head_attached()) {
	facing_left = ((_dir + 450) mod 360 > 180)
	
	scr_play_sound(snd_grapple_fire)
	
	var _grapple_pos = get_hook_pos()
	
	var hook = instance_create_layer(_grapple_pos[0], _grapple_pos[1], layer, obj_hook, {
		speed: 120,
		direction: _dir,
		image_angle: _dir
	})
}