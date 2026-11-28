enemies = []

wave_count = 3

_suppress_destroy = true

on_clear = function() {
	wave_count--
	
	if(wave_count > 0) {
		summon_enemies()
	} else {
		instance_destroy(inst_788885E1_1)
		instance_destroy()
	}
}

summon_enemies = function() {
	if(obj_player.x > 3400) {
		var _last_x = 600
	
		for (var i = 0; i < 6; ++i) {
		    var _enemy = instance_create_depth(
				_last_x,
				200 + irandom_range(-20, 50),
				depth - 1,
				choose(
					obj_enemy_grounded_gun,
					obj_enemy_grounded_gun,
					obj_enemy_grounded_gun,
					obj_enemy_grounded_gun,
					obj_enemy_grounded_laser,
					obj_enemy_flying_gun,
				)
			)
		
			array_push(enemies, _enemy)
		
			_last_x += irandom_range(96, 200)
		}
	} else {
		
		var _last_x = 5248
	
		for (var i = 0; i < 6; ++i) {
		    var _enemy = instance_create_depth(
				_last_x,
				200 + irandom_range(-20, 50),
				depth - 1,
				choose(
					obj_enemy_grounded_gun,
					obj_enemy_grounded_gun,
					obj_enemy_grounded_gun,
					obj_enemy_grounded_gun,
					obj_enemy_grounded_laser,
					obj_enemy_flying_gun,
				)
			)
		
			array_push(enemies, _enemy)
		
			_last_x -= irandom_range(96, 200)
		}
	
	}
}

summon_enemies()