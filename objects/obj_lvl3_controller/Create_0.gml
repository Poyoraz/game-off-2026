if (instance_exists(obj_camera)) {
	camera = obj_camera.id
}

if (instance_exists(obj_player)) {
	player = obj_player.id
}

platform_r = inst_6FFD0FF5.id
platform_l = inst_8A128AF.id
platform_main = inst_6FFD0FF5.id

low_pos = 4500
high_pos = 2000

player_x_prev = 0

level_state = 0
current_phase = 0
last_phase = 5

summon_enemies = method(self, function() {
	//current_phase++

    //if(current_phase == final_phase) {
    //    end_of_level_stuff()
    //    return
    //}

    //var _enemies = []

    //switch(current_phase) {
    //    case 0:
    //        var _enemy = instance_create(obj_enemy)
            
    //        array_push(_enemies, enemy)
    //}


    //var _handler = ins_create(obj_group_handler)

    //_handler.enemies = _enemies
    //_handler.on_clear = method(level_handler, function() {level_state++})

})