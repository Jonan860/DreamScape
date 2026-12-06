function scr_mana_regeneration() {
	with(obj_unit) {
		if(mana != noone and !eaten) {
			var mana_stone_factor = 1 
			if(object_is_ancestor(object_index, obj_hero)) {
				
				for(var i = 0; i < array_length(skills); i++) {
					if(skills[i].Enum = SPELLS.health_stone) {
						var varmapp = skills[i].getAmount()
						var varregen = array_first(varmapp[? "regen"])
						mana_stone_factor *= (1 + varregen)
					}
				}
			}
			mana = max(min(mana + (mana_regen_rate_per_sec * mana_stone_factor) / room_speed * global.gamespeed, max_mana), 0)
		}
	}
}
