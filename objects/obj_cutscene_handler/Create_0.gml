audio_stop_all()

text_items = []

current_item = -1

current_scrib = undefined
	
next_item = method(self, function() {
	current_item++
		
	if(array_length(text_items) <= current_item) {
		room_goto(target_room)
		
		return
	}
	
	typist.reset()
	
	current_scrib = text_items[current_item]
})

typist = scribble_typist()
	.in(0.4, 5)
	.function_on_complete(next_item)