var _save = SaveHandler.file

var _l_wing_down = _save.has_flag("wire_flag_1") && _save.has_flag("wire_flag_2"),
	_r_wing_down = _save.has_flag("wire_flag_3") && _save.has_flag("wire_flag_4")

asset_order = [
	spr_level_boss_9,
	spr_level_boss_8,
	_l_wing_down ? spr_level_boss_7_alt : spr_level_boss_7,
	spr_level_boss_6,
	_r_wing_down ? spr_level_boss_5_alt : spr_level_boss_5,
	spr_level_boss_4,
	spr_level_boss_3,
	spr_level_boss_2,
	spr_level_boss_1,
]

if(_l_wing_down && _r_wing_down) {
	asset_order = [
		spr_level_boss_8,
		spr_level_boss_6
	]
}