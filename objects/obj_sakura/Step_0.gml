if(tied_up) {
	if(global.game.phase = GAME_PHASES.battle) {
		if(!has_spoken_tied and is_friendly_in_territory()) {
			has_spoken_tied = true
			global.game.phase = GAME_PHASES.dialogue
			global.game.dialogue_phase = DIALOGUE_PHASES.sakura_rescue
			audio_play_sound(sound_sakura_hjalp, 0, 0)
		} else if(has_spoken_tied and array_length(creep_buddies) == 0) {
			recieveItem(SPELLS.mana_stone, "x")
			tied_up = false
			sprite_index = list_level_sprites[lvl]
			global.game.phase = GAME_PHASES.dialogue
			global.game.dialogue_phase = DIALOGUE_PHASES.sakura_rescue
			audio_play_sound(sound_sakura_tack, 0, 0)
		} 
	}
}