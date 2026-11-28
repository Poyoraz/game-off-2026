if(timer >= 0) {
	timer--
} else {
	rise_amount += rise_speed
}

var _player_left = room_x_to_gui(obj_player.bbox_left),
	_player_top = room_y_to_gui(obj_player.bbox_top),
	_player_right = room_x_to_gui(obj_player.bbox_right),
	_player_bottom = room_y_to_gui(obj_player.bbox_bottom)
	
if(!is_undefined(vignette_fx)) {
	fx_set_parameter(
		vignette_fx,
		"g_VignetteEdges",
		[
			sin_oscillate(1, 1.15, 12),
			1.3
		]
	)
}

var _x_center = display_get_gui_width() / 2,
	_y_center = display_get_gui_height() / 2

var _ui_left = _x_center + left - 15,
	_ui_top = _y_center/4 + top - 15,
	_ui_right = _x_center + right + 15,
	_ui_bottom = _y_center/4 + bottom + 15
	
current_alpha = scr_ease_value(
	current_alpha,
	rectangle_in_rectangle(
		_player_left,
		_player_top,
		_player_right,
		_player_bottom,
		_ui_left,
		_ui_top,
		_ui_right,
		_ui_bottom
	) ? 30 : 80,
	4,
	true
)