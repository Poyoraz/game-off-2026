function scr_create_after_image_animation(_x, _y, _dir, sprite, _size, flip){
	run_headless_animation(
		new ParallelCombinedAnimation([
			new AfterImage(_dir, 20, sprite, _size, flip)
		]),
		_x,
		_y,
		depth - 1
	)

}

function AfterImage(dir, timer, sprite, _size, flip) constructor {
	self.dir = dir
	self.timer = timer
	self.max_timer = timer
	self.sprite = sprite
	self.size = _size
	self.flip = flip
	
	static action = function() {
		timer--
	}
	
	static condition = function() {
		return timer < 0
	}
	
	static draw = function(parent) {
		var sprite = self.sprite
		var timer = self.timer
		var flip = self.flip
		var size = self.size
		
		var _offset_x = lengthdir_x(max_timer - timer, dir) * 0.25,
			_offset_y = lengthdir_y(max_timer - timer, dir) * 0.25,
			_timer_perc = timer/max_timer
		
		with(parent) {
			draw_sprite_ext(sprite, 0, x - _offset_x, y  - _offset_y, flip * size, size, 0, c_white, _timer_perc - .2)
		}
	}
	
	script_execute(
		BaseAnimation, 
		action, 
		condition, 
		undefined, 
		undefined, 
		draw
	)
}