event_inherited()

#region Jump properties
max_coyote_time = 6
max_jump_buffer = 6

coyote_timer = max_coyote_time
jump_buffer = 0
jump_height = -35

max_slide_effectiveness = 120
slide_effectiveness = max_slide_effectiveness
#endregion

#region Sound handling
step_timer = 0
#endregion

#region Particle types
part_type = particle_get_info(prt_stars).emitters[0].parttype.ind
star_sys = part_system_create_layer(layer, false)
#endregion

#region Attacking and damage
invincibility = 0
disable_hook = false

facing_left = false

attack_combo_counter = 0
#endregion

#region Original Value Initializers
_orig_grav = grav
_orig_drag = air_drag
#endregion

#region Dashing
dashing = false
ground_pounding = false
max_dash_cooldown = 180
dash_cooldown = 0
#endregion

#region Bashing
bashing = noone
hook_bash = false
bash_initialized = false
#endregion

#region UI
screen_transition = 100
start_transition = false
inaction_timer = 0
ui_transparency = 0
visual_health_perc = 100
#endregion

#region Controls control
controls_disabled = false

disable_controls = method(self, function() {
	controls_disabled = true
})

enable_controls = method(self, function() {
	controls_disabled = false
})
#endregion

#region Combat Methods
damage = method(self, function() {
	if(invincibility > 0) return;
	
	global.persistent_player_data.hp--
	invincibility = invincibility_duration
	
	scr_play_sound(choose(
		snd_player_hurt_1,
		snd_player_hurt_2
	))
	
	check_for_death()
})

check_for_death = method(self, function() {
	if(global.persistent_player_data.hp > 0) return;
	
	//run animations here sometime
	
	scr_play_sound(choose(
		snd_player_hurt_1,
		snd_player_hurt_2
	))
	
	global.SEND_TO_CHECKPOINT = SaveHandler.file.checkpoint_activated
	global.persistent_player_data = new PersistentPlayerData()
	
	room_goto(SaveHandler.file.current_level)
})

attack = method(self, function(target, attack_power, _momentum_x, _momentum_y, hit_lag = 0) {
			
	target.transmit_momentum(_momentum_x, false, TransmitMomentumType.ATTACK)
	target.transmit_momentum(_momentum_y, true, TransmitMomentumType.ATTACK)
	
	if(target.object_index == obj_enemy || object_is_ancestor(target.object_index, obj_enemy)) {
		part_particles_create(
			star_sys,
			target.x,
			target.y,
			part_type,
			hit_lag + 5
		)
		
		target.brain_disabled_timer = 30
	
		target.hit_lag = hit_lag
	}

})
#endregion

#region Dash Methods
_physics_item_on_collide = on_collide
on_collide = method(self, function(collidee, vertical) {
	if(dashing) interrupt_dash(collidee)
	
	if(object_is_ancestor(collidee.object_index, obj_terrain)) {
		collidee.on_collided(self)
	}
	
	_physics_item_on_collide(collidee, vertical)
})

dash = method(self, function(_dir) {
	coyote_timer = 0

	horizontal_speed = lengthdir_x(40, _dir)
	
	vertical_speed = max(-15, lengthdir_y(40, _dir))

	disable_air_drag()
	disable_gravity()
	disable_controls()
	dashing = true
	if(_dir == 270) ground_pounding = true

	dash_cooldown = max_dash_cooldown
	
	scr_play_sound(snd_dash)

	alarm[0] = ground_pounding ? 120 : 15
})

interrupt_dash = method(self, function(collidee) {
	var _h_dir = horizontal_speed
	
	if(ground_pounding) create_shockwave(collidee)
	
	var _horizontal_momentum = get_momentum(),
		_vertical_momentum = get_momentum(true)
		
	collidee.transmit_momentum(_horizontal_momentum * 1.2, false, TransmitMomentumType.INTERRUPT_DASH)
	collidee.transmit_momentum(_vertical_momentum * 1/4 , true, TransmitMomentumType.INTERRUPT_DASH)
	
	alarm[0] = -1
	stop_dash()
	
	vertical_speed = -10
	horizontal_speed *= -1
})

create_shockwave = method(self, function(collidee) {
	var colliding_list = ds_list_create()
	
	var _precollide_count = collision_line_list(
		bbox_left, 
		collidee.bbox_top + 1, 
		bbox_right, 
		collidee.bbox_top + 1,
		obj_collidable, false, true,
		colliding_list,
		false
	)
	
	var _precollide_list = ds_list_to_array(colliding_list)
	ds_list_destroy(colliding_list)
	
	for (var i = 0; i < _precollide_count; ++i) {
	    var _item = _precollide_list[i]
		
		_item.transmit_momentum(120, true, TransmitMomentumType.SHOCKWAVE)
	}
	
	array_push(_precollide_list, id)
	
	for (var i = 0; i < 2; ++i) {
	    var _dir =  i * 180
		
		instance_create_depth(
			x,
			collidee.bbox_top,
			depth - 1,
			obj_shockwave,
			{
				direction: _dir,
				initial_items: _precollide_list,
				player_caused: true
			}
		)
	}
})

stop_dash = method(self, function() {
	enable_air_drag()
	enable_gravity()
	enable_controls()
	dashing = false
	ground_pounding = false
	
	vertical_speed /= 4
	horizontal_speed /= 4
})

warp = method(self, function(goal_x, goal_y, traceback = false) {
	scr_create_after_image_animation(
		x, 
		y, 
		point_direction(x, y, goal_x, goal_y),
		get_sprite()[0],
		0.68,
		facing_left ? -1 : 1
	)
	
	if(traceback) scr_play_sound(snd_dash)
	
	scr_warp_object_with_collision(goal_x, goal_y, traceback)
})
#endregion

#region Sprite Methods
get_sprite = method(self, function() {
	if(attack_combo_counter == 1) {
		return [spr_attack_swipe_1, min(20 - alarm[11], 9)]
	} else if(attack_combo_counter == 2) {
		return [spr_attack_swipe_2, min(20 - alarm[11], 9)]
	}
	
	if(abs(horizontal_speed) > 1) {
		return scr_hook_head_attached()
			? [spr_player_walk, floor((current_time % 800) / 200)]
			: [spr_player_walk_headless, floor((current_time % 800) / 200)]
	}
	
	return scr_hook_head_attached()
		? [spr_player_idle, floor((current_time % 1500) / 750) ]
		: [spr_player_idle_headless, floor((current_time % 1500) / 750) ]
})

get_hook_pos = method(self, function() {
	var _left_multiplier = facing_left ? -1 : 1
	
	if(attack_combo_counter == 1) {
		return [x, y]
	} else if(attack_combo_counter == 2) {
		return [x, y]
	}
	
	if(abs(horizontal_speed) > 1) {
		var _image_index = floor((current_time % 800) / 200) mod 2
		
		return [
			[ x - 83 * _left_multiplier, y - 83 ],
			[ x - 83 * _left_multiplier, y - 77 ],
		][_image_index]
	}
	
	var _image_index = floor((current_time % 1500) / 750)
	
	return [
		[ x + 144 * _left_multiplier, y - 29 ],
		[ x + 154 * _left_multiplier, y - 17 ]
	][_image_index]
})
#endregion

#region Bash Methods
set_bash = method(self, function(item, tp_to_while_bashing = false) {
	item.disable_physics()
	
	if(object_is_ancestor(item.object_index, obj_hookable_area) || item.object_index == obj_hookable_area) {
		x = item.x + lengthdir_x(-75, item.direction)
		y = item.y + lengthdir_y(-75, item.direction)
		
		hook_bash = true
	} else {
			
		item.x = room_width + 500
		item.visible = false
		
		if(tp_to_while_bashing) {
			warp(
				item.xprevious,
				item.yprevious,
				true
			)
		}
		
		item.brain_disabled_timer = 120
		
	}
	
	bashing = item
	
	disable_controls()
	disable_gravity()
	
	vertical_speed = 0
	horizontal_speed = 0
	
	bash_initialized = false 
	alarm[1] = 1
})

bash = method(self, function(dir) {
	if(!bash_initialized) return;
	
	enable_controls()
	enable_gravity()
	
	bashing.enable_physics()
	
	static BASH_MOMENTUM = 90
	
	var _momentum_x = lengthdir_x(BASH_MOMENTUM, dir),
		_momentum_y = lengthdir_y(BASH_MOMENTUM, dir)
	
	if(hook_bash) {
		warp(
			x + lengthdir_x(75, dir),
			y + lengthdir_y(75, dir)
		)
	
		transmit_momentum(_momentum_x * 1/2, false, TransmitMomentumType.BASH)
		transmit_momentum(_momentum_y * 1/2, 
			true, 
			TransmitMomentumType.BASH
		)
	} else {
		var _x = x, _y = y
		
		warp(
			x + lengthdir_x(75, dir),
			y + lengthdir_y(75, dir)
		)
		
		var _new_x = x,
			_new_y = y
			
		y = room_height + 999
		
		bashing.x = _x
		bashing.y = _y
		
		bashing.visible = true
		
		with(bashing) {
			scr_warp_object_with_collision(
				_x + lengthdir_x(-100, dir),
				_y + lengthdir_y(-100, dir)
			)
		}
		
		x = _new_x
		y = _new_y
			
		bashing.transmit_momentum(_momentum_x * -5/8, false, TransmitMomentumType.BASH)
		bashing.transmit_momentum(_momentum_y * -5/8, true, TransmitMomentumType.BASH)
	
		transmit_momentum(_momentum_x * 3/8, false, TransmitMomentumType.BASH)
		transmit_momentum(
			// CAP UPWARDS SPEED
			max(
				-28,
				_momentum_y * 3/8
			), 
			true, 
			TransmitMomentumType.BASH
		)
	}
	
	hook_bash = false
	
	bashing = noone
})
#endregion