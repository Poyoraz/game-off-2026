if (instance_exists(obj_camera)) {
	camera = obj_camera.id
}

if (instance_exists(obj_player)) {
	player = obj_player.id
}

platform_r = inst_144883E6.id
platform_l = inst_8A128AF.id
platform_main = inst_6FFD0FF5.id

ground1 = noone
ground2 = noone

low_pos = 4500
mid_pos = 2800
high_pos = 2300

height = 0

fall_speed = 50

blur_layer_fx = layer_get_fx("LinearBlurFx")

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
				instance_create_layer(3800, -120, "Instances", obj_enemy_flying_gun, {
					default_enemy_state: EnemyStates.PRE_FLIGHT
				}),
				instance_create_layer(4440, -120, "Instances", obj_enemy_flying_laser, {
					default_enemy_state: EnemyStates.PRE_FLIGHT
				}),
				instance_create_layer(4130, -120, "Instances", obj_enemy_flying_laser, {
					default_enemy_state: EnemyStates.PRE_FLIGHT
				})
			)
		
		break;
		
		case 3:
		    array_push(
				_enemies,
				instance_create_layer(3800, -120, "Instances", obj_enemy_grounded_gun),
				instance_create_layer(3900, -120, "Instances", obj_enemy_grounded_gun),
				instance_create_layer(4000, -120, "Instances", obj_enemy_grounded_gun),
				instance_create_layer(4440, -120, "Instances", obj_enemy_flying_laser, {
					default_enemy_state: EnemyStates.PRE_FLIGHT
				}),
				instance_create_layer(2176, 4096, "Instances", obj_enemy_flying_laser, {
					default_enemy_state: EnemyStates.PRE_FLIGHT
				}),
				instance_create_layer(5088, 4096, "Instances", obj_enemy_flying_laser, {
					default_enemy_state: EnemyStates.PRE_FLIGHT
				})
			)
		
		break;
		
		case 4:
		    array_push(
				_enemies,
				instance_create_layer(3800, -120, "Instances", obj_enemy_grounded_gun),
				instance_create_layer(3900, -120, "Instances", obj_enemy_grounded_laser, {
					is_shielded: true
				}),
				instance_create_layer(4440, -120, "Instances", obj_enemy_flying_laser, {
					default_enemy_state: EnemyStates.PRE_FLIGHT
				}),
				instance_create_layer(5088, 4096, "Instances", obj_enemy_flying_gun, {
					default_enemy_state: EnemyStates.PRE_FLIGHT,
					is_shielded: true
				})
			)
		break;
		
		case 5:
		    array_push(
				_enemies,
				instance_create_layer(3800, -120, "Instances", obj_enemy_grounded_gun),
				instance_create_layer(4200, -120, "Instances", obj_enemy_grounded_gun, {
					is_shielded: true
				}),
				instance_create_layer(3700, -120, "Instances", obj_enemy_grounded_gun, {
					is_shielded: true
				}),
				instance_create_layer(3900, -120, "Instances", obj_enemy_grounded_laser),
				instance_create_layer(4000, -120, "Instances", obj_enemy_grounded_gun),
				instance_create_layer(4440, -120, "Instances", obj_enemy_flying_laser, {
					default_enemy_state: EnemyStates.PRE_FLIGHT
				}),
				instance_create_layer(5088, 4096, "Instances", obj_enemy_flying_gun, {
					default_enemy_state: EnemyStates.PRE_FLIGHT
				})
			)
		
		break;
    }

    var _handler = instance_create_layer(3648, 2816, "Instances", obj_enemy_group_handler)

    _handler.enemies = _enemies
    _handler.on_clear = method(self, function() {
		level_state++
	})
})