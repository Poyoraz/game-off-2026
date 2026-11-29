function EnemyExplosiveGun() : EnemyWeapon() constructor{
	cooldown = 400
	range = 800

	static tick = function(enemy) {
		if(point_distance(enemy.x, enemy.y, obj_player.x, obj_player.y) < range) {
			cooldown--
			
			if(cooldown < 0) {
				instance_create_layer(
					enemy.x,
					enemy.y,
					enemy.layer,
					obj_explosive_bullet,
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