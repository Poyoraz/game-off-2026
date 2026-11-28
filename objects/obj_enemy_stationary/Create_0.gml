// Inherit the parent event
event_inherited();


_enemy_transmit_momentum = transmit_momentum
transmit_momentum = method(self, function(momentum, vertical = false, type = TransmitMomentumType.COLLISION) {	
	if(array_contains([TransmitMomentumType.ATTACK, TransmitMomentumType.SHOCKWAVE], type)) {
		
		damage_check(momentum * 1.5)
		
		if(!instance_exists(self)) return;
	}
	
	_enemy_transmit_momentum(momentum, vertical, type)
})