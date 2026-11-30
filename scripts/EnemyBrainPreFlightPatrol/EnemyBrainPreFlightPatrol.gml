function EnemyBrainPreFlightPatrol() : EnemyBrain() constructor{
	
	
	static tick = function(enemy) {
		var _y_diff = obj_player.y - enemy.y
		
		if(abs(_y_diff) < 150) {
			with(enemy) {
				scr_change_enemy_state(EnemyStates.AIR_PATROL)
			}
			
			return
		}
		
		vertical_speed += sign(_y_diff) * 5
		
	}
}