function scr_hp_regeneration() {
	with(obj_unit) {
		if(HP > 0 and !eaten) {
			var frenzyAmountMap = spellToAmount(SPELLS.unholy_frenzy)
			var frenzyAmount = array_first(frenzyAmountMap[? "damage"])
			var frenzyFactor = (scr_is_debuffed(SPELLS.unholy_frenzy) ? frenzyAmount : 0)
			var health_stone_term = 0
			if(object_is_ancestor(object_index, obj_hero)) {
				
				for(var i = 0; i < array_length(skills); i++) {
					if(skills[i].Enum = SPELLS.health_stone) {
						var varmapp = skills[i].getAmount()
						var varregen = array_first(varmapp[? "regen"])
						health_stone_term += varregen
					}
				}
			}
			HP = min(HP + (HP_regeneration_rate - frenzyFactor + health_stone_term + get_max_aura(id, obj_unholy_aura_animator)) / room_speed * global.gamespeed, max_HP)
		}
	}
}
