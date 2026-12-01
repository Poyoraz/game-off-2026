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
		//scr_lock_camera(camera.x,camera.y)
		alarm_set(0,55)
		level_state++
	break;
	
	case 3: // wait a couple seconds (alarm 0) for door to close
		break;
		
	case 4: // re-enable player control and drop platforms
		player.controls_disabled = false
		
		platform_l.y = scr_ease_value(platform_l.y, low_pos, 10)
		platform_r.y = scr_ease_value(platform_r.y, low_pos, 10)
		
		if(platform_l.y >= low_pos) {
			level_state++
		}
	break;
	
	case 5: // summon enemies on plaforms off-screen and raise platforms
		layer_set_visible("ShakeFx", true)
		layer_set_visible("LinearBlurFx", true)
		summon_enemies()
		level_state++
	break;
	
	case 6: // move plaforms up
		platform_l.y = scr_ease_value(platform_l.y, high_pos, 10, true)
		platform_r.y = scr_ease_value(platform_r.y, high_pos, 10, true)
		if(platform_l.y <= high_pos) {
			level_state++
		}
	break;
	
	case 7: // move plaforms up
		with(obj_enemy) {
			scr_change_enemy_state(EnemyStates.CHASE_PLAYER)
		}
		level_state++
	break;
	
	case 8:
		break
	
	case 9:
		summon_enemies()
		level_state++
		break
	
	case 10:
		break
	
	case 11:
		summon_enemies()
		level_state++
		break
	
	case 12:
		break
	
	case 13:
		summon_enemies()
		level_state++
		break
	
	case 14:
		break
	
	case 15:
		summon_enemies()
		level_state++
		break
	
	case 17:
		ground1 = instance_create_layer(2720, 9000, layer, obj_moving_platform, { drawn_sprite: spr_block_9slice })
	
		ground1.image_yscale = 25
		ground1.image_xscale = 25
		
		ground2 = instance_create_layer(4576, 9000, layer, obj_moving_platform, { drawn_sprite: spr_block_9slice })
		
		ground2.image_yscale = 25
		ground2.image_xscale = 25
		
		var _transition = instance_create_layer(3648, 4232, layer, obj_level_transition, {
			target_room: room_pre_level_4
		})
		
		_transition.image_xscale = 10
		
		level_state++
		break
		
	case 18:
		layer_set_visible("ShakeFx", false)
		layer_set_visible("LinearBlurFx", false)
		platform_l.y = scr_ease_value(platform_l.y, 3292, 60, true)
		platform_r.y = scr_ease_value(platform_r.y, 3292, 60, true)
		ground1.y = scr_ease_value(ground1.y, 4232, 60, true)
		ground2.y = scr_ease_value(ground2.y, 4232, 60, true)
		
		fall_speed = scr_ease_value(fall_speed, 0, 60, true)
		
		SaveHandler.file.clear_flags()
		
		break
	
	default:
		break;
}

if (current_phase <= final_phase && player.y > 9000) {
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
	
	player.damage()
}