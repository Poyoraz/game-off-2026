enemies = []

with(obj_enemy) {
	array_push(other.enemies, self)
}

with(obj_enemy_spawner) {
	array_push(other.enemies, self)
}

on_clear = function() {
	instance_destroy(inst_788885E1)
}