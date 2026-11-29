event_inherited()

on_grapple_pull = method(self, function(force, dir) {
	var _block = instance_create_layer(x, y, obj_player.layer, obj_malleable_block)
		
	obj_player.set_bash(_block)
		
	return
})