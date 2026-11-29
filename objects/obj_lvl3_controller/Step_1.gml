switch(level_state) {
	case 0: // initital player movement + pan out
		if(player.x > player_x_prev) {
			scr_set_camera_zoom_level(1 + player.x / 1280)
			camera_set_view_border(view_camera[0], 1024 + player.x, 604 + player.x)
			player_x_prev = player.x
		}
	break;
	
	case 1: // take control and walk to center of platform
		player.controls_disabled = true
		
		if (player.x < 3648) {
			player.horizontal_speed = 15
		} else {
			player.horizontal_speed = 0
			level_state++
		}
	break;
	
	case 2: // lock cam and shut door, wait before restoring controls so they don't sneak out
		inst_302A8C73.lock_vertical = false
		scr_lock_camera(camera.x,camera.y)
		alarm_set(0,120)
		level_state++
	break;
	
	case 3:
		break;
		
	case 4:
		player.controls_disabled = false
		
		platform_l.y = scr_ease_value(platform_l.y, low_pos, 10)
		
		if(platform_l <= low_pos) {
			level_state++
		}
	break;
	
	case 5:
		summon_enemies()
	break;
	
	case 6:
	break;
	
	default:
		break;
}

if (current_phase <= last_phase && player.y > 4000) {
	run_headless_animation(
		new LinearCombinedAnimation([
		  impact_frame(15),
		  new RunFunctionAnimation(function() {
		    player.x = 3648
		    player.y = 2500
		  })
		]),
		player.x,
		player.y,
		-999
	)

	//player.x = 3648
	//player.y = 2500
	
	player.damage()
}