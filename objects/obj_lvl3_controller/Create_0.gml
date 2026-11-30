if (instance_exists(obj_camera)) {
	camera = obj_camera.id
}

if (instance_exists(obj_player)) {
	player = obj_player.id
}

platform_r = inst_144883E6.id
platform_l = inst_8A128AF.id
platform_main = inst_6FFD0FF5.id

low_pos = 4500
mid_pos = 2800
high_pos = 2000

player_x_prev = 0

level_state = 0
current_phase = 0
final_phase = 5

summon_enemies = method(self, function() {
	current_phase++

    if(current_phase > final_phase) {
        //end_of_level_stuff()
        return
    }

    var _enemies = []

    switch(current_phase) {
        case 1:
		    array_push(
				_enemies,
				instance_create_layer(2208, 4200, "Instances", obj_enemy_grounded_laser),
				instance_create_layer(5088, 4200, "Instances", obj_enemy_grounded_laser)
			)
		break;
		
		case 2:
		    array_push(
				_enemies,
				instance_create_layer(2208, 4200, "Instances", obj_enemy_grounded_laser),
				instance_create_layer(5088, 4200, "Instances", obj_enemy_grounded_laser)
			)
		
		break;
		
		case 3:
		
		break;
		
		case 4:
		
		break;
		
		case 5:
		
		break;
    }

    var _handler = instance_create_layer(3648, 2816, "Instances", obj_enemy_group_handler)

    _handler.enemies = _enemies
    _handler.on_clear = method(obj_lvl3_controller, function() { level_state++; current_phase++  })
})