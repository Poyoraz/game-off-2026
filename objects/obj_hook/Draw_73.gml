draw_self()

if(mouse_check_button_pressed(mb_middle)) {
	show_debug_message(
		[
			$"x + {obj_player.x - mouse_x}",
			$"y + {obj_player.y - mouse_y}",
		]
	)
}