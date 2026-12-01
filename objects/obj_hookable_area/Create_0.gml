// Inherit the parent event
event_inherited();

on_grapple_hook = method(self, function() {
	obj_player.vertical_speed = 0
	obj_player.horizontal_speed = 0
	
	obj_player.set_bash(self, true)
		
	return noone
})

direction = image_angle