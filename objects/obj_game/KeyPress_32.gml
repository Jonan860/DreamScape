if(room = room_map) {
	var dialog_is_playing = false
	//for(var i = 0; i < array_length(list_dialogues_sounds); i++) {
		//if(audio_is_playing(list_dialogues_sounds[i])) {
		//	dialog_is_playing = true
		//	break;
	//	}
	//}
	if(phase = GAME_PHASES.dialogue and !dialog_is_playing ) {
		switch(global.game.dialogue_phase) {
			case DIALOGUE_PHASES.main: 
				if(scr_is_it_time_for_battle(global.dialogue.dialogue_number)) {
					phase = GAME_PHASES.battle
					global.dialogue.dialogue_phase_number++
					global.dialogue.dialogue_number++;
				} else {
					var skip = true
					while(skip) {
						global.dialogue.dialogue_number++; 
						if(!(global.sakura.tied_up and (global.dialogue.list_of_dialogue_speaker[global.dialogue.dialogue_number] = global.sakura_dialogue or global.dialogue.list_of_audience[global.dialogue.dialogue_number] = global.sakura_dialogue))) {
							skip = false
							var varsound = global.dialogue.list_of_sound[global.dialogue.dialogue_number]
							audio_play_sound(varsound, 0, 0); break;
						}
					}
				}; break;
			case DIALOGUE_PHASES.sakura_rescue : 
				if(scr_is_it_time_for_battle(global.dialogue.dialogue_number_sakura_rescue)) {
					phase = GAME_PHASES.battle
					global.dialogue.dialogue_phase_number_sakura_rescue++
					global.dialogue.dialogue_number_sakura_rescue++;
				} else {
					global.dialogue.dialogue_number_sakura_rescue++;
					var varsound = global.dialogue.list_of_sound_sakura[global.dialogue.dialogue_number_sakura_rescue]
					audio_play_sound(varsound, 0, 0); break;
				}
		}
	}
}