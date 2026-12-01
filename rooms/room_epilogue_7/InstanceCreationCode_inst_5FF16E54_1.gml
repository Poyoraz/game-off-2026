asset_order = [
	spr_mountains, 
	spr_floor, 
	spr_trees_back, 
	spr_trees_mid, 
	spr_trees_fore,
	spr_clouds
]
distance_multipliers = array_map([0.5, 0.6, 0.8, 0.9, 0.3, 1, 1, 1, 1], function(_num) {
	return _num * 2
})