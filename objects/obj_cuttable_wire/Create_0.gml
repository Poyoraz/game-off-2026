// Inherit the parent event
event_inherited();


_destructable_trasmit_momentum = transmit_momentum
transmit_momentum = method(self, function(momentum, vertical = false, type = TransmitMomentumType.COLLISION) {
	if(type == TransmitMomentumType.COLLISION) _destructable_trasmit_momentum(momentum, vertical, type)
})

