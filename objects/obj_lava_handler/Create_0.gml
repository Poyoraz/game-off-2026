rise_amount = 0

alarm[0] = 3

scrib = scribble("[shake]WARNING, INCREASING HEAT IN PLANET CORE, RISING LAVA IMMINENT")
	.starting_format("fnt_large", c_white)
	.align(fa_center, fa_middle)
	.wrap(1200)
	
current_alpha = 80

left = scrib.get_left()
right = scrib.get_right()
top = scrib.get_top()
bottom = scrib.get_bottom()

camera = obj_camera.camera

initial_timer = timer


if(layer_exists("Vignette")) {
	var _layer = layer_get_id("Vignette")
	
	vignette_fx = layer_get_fx(_layer)
} else {
	vignette_fx = undefined
}