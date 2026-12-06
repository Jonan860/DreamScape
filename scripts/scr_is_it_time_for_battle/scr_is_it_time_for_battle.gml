function scr_is_it_time_for_battle(var_dialogue_number) {
	with(global.dialogue) {
		switch(global.game.dialogue_phase) {
			case DIALOGUE_PHASES.main:
			if(list_of_dialogue_numbers_where_dialogue_change_to_battle_phase[dialogue_phase_number] - 1 <= var_dialogue_number) {
				return 1
			}; break
			case DIALOGUE_PHASES.sakura_rescue:
			if(list_of_dialogue_numbers_where_dialogue_change_to_battle_phase_sakura_rescue[dialogue_phase_number_sakura_rescue] - 1 <= var_dialogue_number) {
				return 1
			}; break
		}
	}
	return 0
}
