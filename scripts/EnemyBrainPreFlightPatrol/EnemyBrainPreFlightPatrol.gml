function EnemyBrainPreFlightPatrol() : EnemyBrain() constructor{
	
	upward_diff = irandom_range(400, 600)
	
	static tick = function(enemy) {
		var _y_diff = obj_player.y - enemy.y
		
		if((_y_diff < upward_diff && _y_diff > 0) || _y_diff == 0) {
			with(enemy) {
				scr_change_enemy_state(EnemyStates.AIR_PATROL)
			}
			
			return
		}
		
		enemy.vertical_speed = sign(_y_diff) * 30
		
	}
}