scr_play_sound(mus_level_2_ambient)

text_items = [
	scribble("Bryn got away safely from the rising lava,[delay,1500] as she left, she saw a volcano form from inside of the Siphon HQ, everyone scrambling to escape.[delay,3600]")
		.align(fa_center, fa_middle)
		.wrap(room_width - 200),
	scribble("[fnt_italicized]Serves them right[/font][delay,600] she thought to herself.[delay,1500] Then suddenly,[delay,700] the Snake Construct emerged from lava, having completely repaired itself,[delay,700] rescuing people.[delay,3600]")
		.align(fa_center, fa_middle)
		.wrap(room_width - 200),
	scribble("The Constructs were back,[delay,300] it had worked,[delay,700] she succeeded in bringing the Dragonic Construct back, all the Constructs back.[delay,3600]")
		.align(fa_center, fa_middle)
		.wrap(room_width - 200),
	scribble("She rushed back home, to see her people warm and safe again.[delay,3600]")
		.align(fa_center, fa_middle)
		.wrap(room_width - 200),
	scribble("[fnt_damage]Seismic Shift[delay,3600]")
		.align(fa_center, fa_middle)
		.wrap(room_width - 200),
	scribble($"A game by: [delay,400]\n{
		script_execute_ext(
			string_join, 
			array_concat(
				[", [delay,700]\n"],
				array_shuffle([
					"Poyoraz",
					"flatpancakesss",
					"Ashtral",
					"ArtOfNate",
					"L'il Toothpick",
					"Nintendude794",
					"styxmoth",
					"Lavvy"
				])
			)
		)
	}[delay,4500]")
		.align(fa_center, fa_middle)
		.wrap(room_width - 200),
	scribble($"[fnt_large]Programming: [/font]\n{
		script_execute_ext(
			string_join, 
			array_concat(
				[", \n"],
				array_shuffle([
					"Poyoraz: Engine Development, FX, Boss Design, Implementation",
					"Ashtral: Cutscenes, Physics and Gamefeel"
				])
			)
		)
	}[delay,3600]")
		.align(fa_center, fa_middle)
		.wrap(room_width - 200),
	scribble($"[fnt_large]Art: [/font]\n {
		script_execute_ext(
			string_join, 
			array_concat(
				[", \n"],
				array_shuffle([
					"ArtOfNate: Concept artist for the Dragonic Construct and Bryn. Background Artist for Level 4.",
					"Ashtral: Sprite Animator for enemies",
					"styxmoth: Character Animator for Bryn",
					"Lavvy: Background artist for Level 1 and the Title Screen. Level Assets",
				])
			)
		)
	}[delay,3600]")
		.align(fa_center, fa_middle)
		.wrap(room_width - 200),
	scribble($"[fnt_large]Music and Sound Design: [/font]\n {
		script_execute_ext(
			string_join, 
			[
				", \n",
				"L'il Toothpick: Lead Sound Designer and Composer.",
				"nintendude794: Musical Consultant"
			]
		)
	}[delay,3600]")
		.align(fa_center, fa_middle)
		.wrap(room_width - 200),
	scribble($"[fnt_large]Level Design: [/font]\n {
		script_execute_ext(
			string_join, 
			[
				", \n",
				"flatpancakess: Level 1 and Level 2.",
				"Poyoraz: Level 3 and Level 4"
			]
		)
	}[delay,3600]")
		.align(fa_center, fa_middle)
		.wrap(room_width - 200),
	scribble("Made for Gameoff 2026[delay, 2000]")
		.align(fa_center, fa_middle)
		.wrap(room_width - 200),
	scribble("Thanks for Playing![delay, 999999]")
		.align(fa_center, fa_middle)
		.wrap(room_width - 200),
]