idd = global.next_idd
global.next_idd += 1
skills = []
buttonToSkill = ds_map_create()
decloak = createSpell(SPELLS.decloak, "s")
decloak.lvl = 1
action_bar = 0
action_bar_speed = 1
amplification = 1
setAltitude = function(_altitude) {
	if(tile != noone) {
		scr_make_room_for_instance_on_tile(tile, _altitude)
		tile.occupants[? altitude] = array_filter(tile.occupants[? altitude], function(value, index) {return value != id})
		//array_remove_value(tile.occupants[? altitude], id)
		array_push(tile.occupants[? _altitude], id)
	}
	altitude = _altitude
}
list_of_territory_tiles = []
var var_tile_scale = sprite_get_height(spr_hexagon_pink) / max(sprite_height, sprite_width)
image_yscale = var_tile_scale; image_xscale = var_tile_scale
path = []
list_path_arrow_directions = []
tile = coordToTile()
destination = noone
start_tile = noone
phase = UNIT_PHASES.idle
target = noone
optimal_path = []
tiles_within_range = []
element = ELEMENTS.normal

HP_regeneration_rate = 0
max_mana = noone
mana = noone
lvl = noone
altitude = ALTITUDES.ground
base_altitude = ALTITUDES.ground

experience_to_give = noone
enemy_ai_spell_counter = 1
player_ai_spell_counter = 1
player_ai_idle_counter = 1
missing_time = 0
attack_animator = noone
creep_buddies = []
piercing = 0


if(variable_instance_exists(id, "owner") and owner == global.player and !object_is_ancestor(object_index, obj_hero) and object_index != obj_lille_skutt) {
	sell = createSpell(SPELLS.sell, "c")
	sell.lvl = 1;
}
gosas = false
//armor_coverage = []
armor = 0
//function averageArmor() {
//	var varAverage = 0
//	for(var i = 0; i < array_length(armor_coverage); i++) {
//		varAverage += armor_coverage[i] * armor[i] / 100
//	}
//	return varAverage
//}
list_of_active_debuff_structs = []
list_of_active_buff_structs = []
eaten = 0
tied_up = 0
stunned = 0
time_until_stunned_clear = 0
invisible = 0

HP_bar_height = sprite_get_height(spr_hexagon_pink)/16
HP_bar_width = sprite_get_width(spr_hexagon_pink) * 2/3
hp_bar_translate_y = sprite_get_height(spr_hexagon_pink)/2 * 3/4



has_waited_for_blocker_to_move = 0

reduceDebuffDuration = function(dispelAmount) {
	scr_sort_debuff_list_after_dispellity()
	for(var i = 0; i < array_length(list_of_active_debuff_structs); i++) {
		if(dispelAmount == 0) {
			break;
		}
		with(list_of_active_debuff_structs[i]) {
			duration -= min(total_duration * dispelAmount / spellHealth, duration)
			dispelAmount -= min(dispelAmount, duration / total_duration * spellHealth)
		}
	}
}

reduceBuffDuration = function(dispelAmount) {
	scr_sort_buff_list_after_dispellity()
	for(var i = 0; i < array_length(list_of_active_buff_structs); i++) {
		if(dispelAmount == 0) {
			break;
		}
		with(list_of_active_buff_structs[i]) {
			duration -= min(total_duration * dispelAmount / spellHealth, duration)
			dispelAmount -= min(dispelAmount, duration / total_duration * spellHealth)
		}
	}
}

scr_update_accuracy = function() {
	var cursed = scr_is_debuffed(SPELLS.curse)
	if(cursed) {
		accuracy = base_accuracy * find_active_debuff(SPELLS.curse).amount
	}
}

scr_update_action_bar_speed = function() {
	var slowFactor = 1 - (scr_is_debuffed(SPELLS.slow) ? (find_active_debuff(SPELLS.slow).amount) : 0)
	var crippleFactor = 1 - (scr_is_debuffed(SPELLS.cripple) ? (find_active_debuff(SPELLS.cripple).amount / 100) : 0)
	var frenzyAmountMap = spellToAmount(SPELLS.unholy_frenzy)
	var frenzyAmount = array_first(frenzyAmountMap[? "speed"]) / 100
	var frenzyFactor = 1 + (scr_is_debuffed(SPELLS.unholy_frenzy) ? frenzyAmount : 0)
	
	var hastes = 0
	var haste_bonus = spellToAmount(SPELLS.haste) / 100
	if(scr_is_buffed(SPELLS.haste)) {
		for(var i = 0; i < array_length(list_of_active_buff_structs); i++) {
			if(list_of_active_buff_structs[i].Enum == SPELLS.haste) {
				hastes += 1
			}
		}
	}
	
	var hasteFactor =  power(1 + haste_bonus, hastes)
	action_bar_speed = frenzyFactor * hasteFactor * crippleFactor * slowFactor
}


evaluate_HP_goodness = function() {
	var footmodel = instance_create_depth(-10000, -10000, 0, obj_footman)
	footmodel.owner = owner == global.player ? global.enemy : global.player
	var damage_store = damage
	var hpStore = HP
	scr_convert_damage_to_accuracy_included_damage(footmodel)
	with(footmodel) {
		scr_convert_damage_to_accuracy_included_damage(other)
	}
	attackEffectWrapper(self, footmodel, true)
	attackEffectWrapper(footmodel, self, true)
	var damageRateFoot = (hpStore - HP) / footmodel.attack_cost * room_speed
	var damageRate = (footmodel.max_HP - footmodel.HP) / attack_cost * room_speed *  action_bar_speed
	var lifeTime1hp = 1 / damageRateFoot
	HP = hpStore
	damage = damage_store
	instance_destroy(footmodel, false)
	var goodness = lifeTime1hp * damageRate / (global.footmanVsFootman.lifetime1HP * global.footmanVsFootman.damageRate)
	return goodness
}

unapply = function(buffEnum) {
	var weirdVar = buffEnum
	var bothList = [list_of_active_buff_structs, list_of_active_debuff_structs]
	for(var j = 0; j < array_length(bothList); j++) {
		var thisList = bothList[j]
		for(var i = 0; i < array_length(thisList); i++) {
			
				if(thisList[i].Enum == buffEnum) {
					var varbuff = thisList[i]
					
					thisList = array_delete(thisList, i, 1)
					varbuff.unapply()
					//thisList = array_filter(thisList, function(value, index) {return value.Enum != weirdVar})
					//array_remove_value(other.list_of_active_debuff_structs, self)
					exit;
				}
		}
	}
}

hp_goodness = 1


save = function() { 
	var s = {}
	s.sprite_index = sprite_index
	s.image_xscale = image_xscale
	s.image_yscale = image_yscale
	s._direction = direction
	s._depth = depth
	s._speed = speed
	s.phase = phase
	s.owner = scr_get_idd(owner)
	s.stunned = stunned
	s.gosas = gosas
	s.enemy_ai_spell_counter = enemy_ai_spell_counter
	s.movement_cost = movement_cost
	s.attack_cost = attack_cost
	s.damage = damage
	s.amplification = amplification
	s.armor = armor
	s.range = range
	s.accuracy = accuracy
	s.base_accuracy = base_accuracy
	s.evasiveness = evasiveness
	if(variable_instance_exists(id, "mana_regen_rate_per_sec")) {
		s.mana_regen_rate_per_sec = mana_regen_rate_per_sec
	}
	s.max_action_bar = max_action_bar
	s.HP = HP
	s.max_HP = max_HP
	s.idd = idd
	s.target = scr_get_idd(target)
	if(destination != noone) {
		s.destinationX = destination.tile_x
		s.destinationY = destination.tile_y
	}
	s.eaten = eaten
	s.tied_up = tied_up
	s.has_waited_for_blocker_to_move = has_waited_for_blocker_to_move
	s.path = saveTileList(path)
	s.optimal_path = saveTileList(optimal_path)
	s.tiles_within_range = saveTileList(tiles_within_range)
	s.list_path_arrow_directions = list_path_arrow_directions
	s.list_of_active_debuff_structs = list_of_active_debuff_structs
	s.list_of_active_buff_structs = list_of_active_buff_structs
	s.lvl = lvl
	s.mana = mana
	s.max_mana = max_mana
	s.selected = 0
	with(global.tile_selected) {
		for(var i = 0; i < array_length(selected_units); i++) {
			if(instance_exists(selected_units[i].id) and selected_units[i].id == other.id) {
				s.selected = 1
			}
		}
	}
	s.altitude = altitude
	if(tile != noone) { // could be soul
		s.tileX = tile.tile_x; s.tileY = tile.tile_y
	} else {
		show_debug_message("heuj")
	}
	if(start_tile != noone) { // could be soul
		s.start_tileX = start_tile.tile_x; s.start_tileY = start_tile.tile_y
	} else {
		show_debug_message("hseuj")
	}
	s.x = x; s.y = y
	if(variable_instance_exists(id, "skills")) {
		s.skillLevels = []
		s.skillsEnum = []
		for(var i = 0; i < array_length(skills); i++) {
			array_push(s.skillLevels, skills[i].lvl)
			array_push(s.skillsEnum, skills[i].Enum)
		}
	}
	if(variable_instance_exists(id, "summon_time_left")) {
		s.summon_time_left = summon_time_left
	}
	if(variable_instance_exists(id, "experience")) {
		s.experience = experience
		s.experience_to_level_up = experience_to_level_up
		s.lvl = lvl
	}
	if(variable_instance_exists(id, "object_in_stomach")) {
		s.object_in_stomach = scr_get_idd(object_in_stomach)
	}
	if(variable_instance_exists(id, "list_of_territory_tiles")) {
		s.list_of_territory_tiles = saveTileList(list_of_territory_tiles)
	}
	if(variable_instance_exists(id, "build_progress")) {
		s.build_progress = build_progress
	}
	if(variable_instance_exists(id, "queue_list")) {
		s.queue_list = queue_list
	}
	if(variable_instance_exists(id, "is_building")) {
		s.is_building = is_building
	}
	if(variable_instance_exists(id, "number_of_ability_points")) {
		s.number_of_ability_points = number_of_ability_points
	}
	
	s.action_bar = action_bar
	return s
}


load = function(s) {
	sprite_index = s.sprite_index
	image_xscale = s.image_xscale
	image_yscale = s.image_yscale
	depth = s._depth
	speed = s._speed
	direction = s._direction
	phase = s.phase
	enemy_ai_spell_counter = s.enemy_ai_spell_counter
	movement_cost = s.movement_cost
	attack_cost = s.attack_cost
	damage = s.damage
	amplification = s.amplification
	armor = s.armor
	range = s.range
	stunned = s.stunned
	gosas = s.gosas
	accuracy = s.accuracy
	base_accuracy = s.base_accuracy
	evasiveness = s.evasiveness
	if(variable_instance_exists(id, "mana_regen_rate_per_sec")) {
		mana_regen_rate_per_sec = s.mana_regen_rate_per_sec
	}
	max_action_bar = s.max_action_bar
	HP = s.HP
	max_HP = s.max_HP
	owner = s.owner
	if(variable_struct_exists(s, "destinationX")) {
		destination = getTile(s.destinationX, s.destinationY)
	} else {
		destination = noone
	}
	eaten = s.eaten
	tied_up = s.tied_up
	has_waited_for_blocker_to_move = s.has_waited_for_blocker_to_move
	path = loadTileList(path, s.path)
	optimal_path = loadTileList(optimal_path, s.optimal_path)
	tiles_within_range = loadTileList(tiles_within_range, s.tiles_within_range)
	list_path_arrow_directions = s.list_path_arrow_directions
	list_of_active_debuff_structs = s.list_of_active_debuff_structs
	list_of_active_buff_structs = s.list_of_active_buff_structs
	idd = s.idd
	target = s.target
	lvl = s.lvl
	mana = s.mana
	max_mana = s.max_mana
	altitude = s.altitude
	x = s.x; y = s.y
	if(variable_struct_exists(s, "tileX")) {
		if(!eaten) {
			scr_move_to_tile(getTile(s.tileX, s.tileY))
		} else {
			tile = getTile(s.tileX, s.tileY)
		}
	}
	if(variable_struct_exists(s, "start_tileX")) {
		start_tile = getTile(s.start_tileX, s.start_tileY)
	}
	if(s.selected) {
		with(global.tile_selected) {
			array_push(selected_units, other.id)
		}
	}
	if(variable_instance_exists(id, "skills")) {
		
		var varitembuttons = ["z", "x", "c"]
		for(var i = 0; i < array_length(s.skillsEnum); i++) {
				
			if(array_contains([SPELLS.health_stone , SPELLS.mana_stone], s.skillsEnum[i])) {
				recieveItem(s.skillsEnum[i], varitembuttons[0])
				array_delete(varitembuttons, 0, 1)
			} 
			else 
			{	
				skills[i].lvl = 0
				repeat(s.skillLevels[i]) {
					skills[i].level_up()
				}
			}
		}
	}
	if(variable_instance_exists(id, "summon_time_left")) {
		summon_time_left = s.summon_time_left
	}
	if(variable_instance_exists(id, "number_of_ability_points")) {
		number_of_ability_points = s.number_of_ability_points
	}
	if(variable_instance_exists(id, "experience")) {
		experience = s.experience
		experience_to_level_up = s.experience_to_level_up
		lvl = s.lvl
	}
	if(variable_instance_exists(id, "object_in_stomach")) {
		object_in_stomach = s.object_in_stomach
	}
	if(variable_instance_exists(id, "list_of_territory_tiles")) {
		list_of_territory_tiles = []
		list_of_territory_tiles = loadTileList(list_of_territory_tiles, s.list_of_territory_tiles)
	}
	
	action_bar = s.action_bar
}