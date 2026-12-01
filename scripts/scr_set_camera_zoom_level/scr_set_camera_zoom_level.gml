function scr_set_camera_zoom_level(zoom){
	if(zoom == 0) return;
	
	obj_camera.zoom_level = zoom

	with(obj_text_area) {
		recalculate()
	}
}