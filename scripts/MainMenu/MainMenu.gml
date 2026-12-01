global.SEND_TO_CHECKPOINT = false

function MainMenu() : BaseRoom() constructor{
	page = new RowNode([
		new ColNode([
			new ButtonNode("New Game", {
				on_click: function() {
					global.persistent_player_data = new PersistentPlayerData()
					texture_prefetch("Player")
					
					scr_play_sound(snd_menu_click)
					room_goto(room_start)
				}
			}),
			new ButtonNode("Load Game", {
				on_click: function() {
					global.SEND_TO_CHECKPOINT = SaveHandler.file.checkpoint_activated
					global.persistent_player_data = new PersistentPlayerData()
					texture_prefetch("Player")
					
					scr_play_sound(snd_menu_click)
					room_goto(SaveHandler.file.current_level)
				}
			}),
			new ButtonNode("Exit", {
				on_click: function() {
					game_end()
				}
			}),
		], {
			v_gap: 16
		})
	], {
		v_gap: 96,
		h_gap: 64,
	})
}