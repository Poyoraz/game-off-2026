if(instance_exists(grappled)) {
	var _displacement_x = grappled.x - grappled.xprevious,
		_displacement_y = grappled.y - grappled.yprevious
		
	x += _displacement_x
	y += _displacement_y
}

var _px = px,
	_py = py
	
with(obj_player) {
	var line_collides = collision_line(
		_px,
		_py,
		other.x,
		other.y,
		obj_collidable,
		false,
		true
	)
		
	if(false && instance_exists(line_collides)) {
		other.fail_hook()
	}
}