function EnemyBasicGun() : EnemyWeapon() constructor{
	cooldown = irandom_range(100, 200)
	range = 1600

	static tick = function(enemy) {
		if(point_distance(enemy.x, enemy.y, obj_player.x, obj_player.y) < range) {
			cooldown--
			
			if(cooldown < 0) {
				instance_create_layer(
					enemy.x,
					enemy.y,
					enemy.layer,
					obj_bullet,
					{
						direction: point_direction(enemy.x, enemy.y, obj_player.x, obj_player.y)
					}
				)
				
				scr_play_sound(
					choose(
						snd_shoot_1,
						snd_shoot_2
					)
				)
				
				cooldown = 400
			}
		}
	}

}