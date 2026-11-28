draw_set_colour(c_maroon)

draw_set_alpha(current_alpha / 100)

var _x_center = display_get_gui_width() / 2,
	_y_center = display_get_gui_height() / 2

draw_rectangle(
	_x_center + left - 15,
	_y_center/4 + top - 15,
	_x_center + right + 15,
	_y_center/4 + bottom + 15,
	false
)

draw_set_colour(c_white)

draw_rectangle(
	_x_center + left - 10,
	_y_center/4 + top - 10,
	_x_center + right + 10,
	_y_center/4 + bottom + 10,
	false
)

draw_set_colour(c_maroon)

draw_rectangle(
	_x_center + left - 5,
	_y_center/4 + top - 5,
	_x_center + right + 5,
	_y_center/4 + bottom + 5,
	false
)

draw_set_colour(c_red)

var _ht = -top + bottom

draw_rectangle(
	_x_center + left - 5,
	_y_center/4 + top - 5 + (_ht * timer/initial_timer),
	_x_center + right + 5,
	_y_center/4 + bottom + 5,
	false
)

draw_set_alpha(1)

scrib
	.blend(c_white, current_alpha / 100)
	.draw(_x_center, _y_center/4)

/*
if(timer > 0) {
	draw_text(20, 20, $"TIME UNTIL LAVA RISING {floor(timer / 0.6)/100}")
} else {
	draw_text(20, 20, $"WARNING, RISING LAVA")
}
*/