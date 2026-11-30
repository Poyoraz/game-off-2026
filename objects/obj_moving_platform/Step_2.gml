// Inherit the parent event
event_inherited();

if(top_collision) {
	ds_list_clear(carry_list)
	
	var _count = collision_rectangle_list(
		bbox_left,
		bbox_top - 3,
		bbox_right,
		bbox_bottom,
		obj_physics_item,
		false,
		true,
		carry_list,
		false
	)
	
	for (var i = 0; i < _count; ++i) {
	    var _item = carry_list[| i]
		
		_item.x += x - xprevious
		_item.y += y - yprevious
	}
}