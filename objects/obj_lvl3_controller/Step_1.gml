switch(level_state) {
	case 0: 
		if(player.x > player_x_prev) {
			scr_set_camera_zoom_level(1 + player.x / 1280)
			camera_set_view_border(view_camera[0], 1024 + player.x, 604 + player.x)
			player_x_prev = player.x
		}
	break;
	
	case 1:
		player.controls_disabled = true
		
		if (player.x < 3648) {
			player.horizontal_speed = 15
		} else {
			player.horizontal_speed = 0
			level_state = 2;
		}
	break;
	
	case 2:
		inst_302A8C73.lock_vertical = false
		scr_lock_camera(camera.x,camera.y)
		player.controls_disabled = false
	break;
}