/**
 * converts a room position to a gui position
 * @param {real} x the x coordinate to convert to gui
 * @param {real} [view] the view number. defaults to 0
 */
function room_x_to_gui(x, view = 0) {
	return (x - camera_get_view_x(view_camera[view])) * (display_get_gui_width() / camera_get_view_width(view_camera[view]));
}
/**
 * converts a room position to a gui position
 * @param {real} y the y coordinate to convert to gui
 * @param {real} [view] the view number. defaults to 0
 */
function room_y_to_gui(y, view = 0) {
	return (y - camera_get_view_y(view_camera[view])) * (display_get_gui_height() / camera_get_view_height(view_camera[view]));
}