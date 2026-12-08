function spellToRightPerform(spell) {
	switch(spell) {
		case SPELLS.carrion_beetles : return method(undefined, carrionBeetleRightPerform)
		case SPELLS.carrion_swarm : return;
		case SPELLS.curse : return method(undefined, curseRightPerform)
		case SPELLS.unholy_frenzy : return method(undefined, unholyFrenzyRightPerform)
		case SPELLS.cripple : return method(undefined, crippleRightPerform)
		case SPELLS.dark_ritual : return method(undefined, darkSacrificeRightPerform)
		case SPELLS.earthshatter : return method(undefined, earthshatterRightPerform)
		case SPELLS.freeze : return method(undefined, freezeRightPerform)
		case SPELLS.frost_nova : return method(undefined, frostNovaRightPerform)
		case SPELLS.golden_dragon : return method(undefined, goldenDragonRightPerform);
		case SPELLS.heal : return method(undefined, healRightPerform)
		case SPELLS.holy_light : return method(undefined, holyLightRightPerform)
		case SPELLS.impale : return;
		case SPELLS.katon_gokakyu_no_jutsu : return method(undefined, katonGokakyuNoJutsuRightPerform)
		case SPELLS.kawarimi_no_jutsu : return method(undefined, kawarimiRightPerform)
		case SPELLS.sleep : return method(undefined, sleepRightPerform)
		case SPELLS.slow : return method(undefined, slowRightPerform)
		case SPELLS.polymorph : return method(undefined, polymorphRightPerform)
		case SPELLS.spell_shield : return;
		case SPELLS.spiked_carapace : return;
		case SPELLS.vampiric_aura : return;
		case SPELLS.raise : return method(undefined, raiseSkeletonRightPerform);
		case SPELLS.buildArcaneSanctum : return method(undefined, buildBuildingRightPressed)
		case SPELLS.buildBarracks : return method(undefined, buildBuildingRightPressed)
		case SPELLS.buildTempleOfOdin : return method(undefined, buildBuildingRightPressed)
		case SPELLS.invisibility  : return method(undefined, invisibilityRightPerform)
		case SPELLS.dispel : return method(undefined, dispelRightPerform)
		case SPELLS.death_coil : return method(undefined, deathCoilRightPerform)
		case SPELLS.ninja_gos : return method(undefined, ninjaGosRightPerform)
		case SPELLS.unholy_aura : return;
		case SPELLS.shannaro : return method(undefined, shannaroRightPerform)
		case SPELLS.iryo_ninjutsu : return method(undefined, iryoNinjutsuRightPerform)
		case SPELLS.life_drain : return method(undefined, lifeDrainRightPerform)
		case SPELLS.silence : return method(undefined, silenceRightPerform)
		case SPELLS.haste: return;
		case SPELLS.flash_heal: return;
		case SPELLS.soul_harvest: return;
		case SPELLS.imba_heal: return method(undefined, healRightPerform)
		case SPELLS.abolish_magic : return method(undefined, abolishMagicRightPerform)
		case SPELLS.death_pact : return method(undefined, deathPactRightPerform)
	}
}

function ninjaGosRightPerform(_unit) {
	
	with(obj_unit) {
		unit_detarget(other.owner)
	}
	var _duration = getDuration()
	with(owner) {
		setAltitude(ALTITUDES.invisible)
		phase = UNIT_PHASES.ninja_gos;
		instance_create_depth(0, 0, 0, obj_ninja_gos_animator, {owner : ninja_gos, target : _unit, duration : _duration})
		target = _unit
		destination = _unit.tile
		scr_update_path_to_destination()
		action_bar = 0
	}
}

function silenceRightPerform(varTile) {
		
	with(instance_create_depth(varTile._x, varTile._y, 0, obj_silence_animator, {owner : other})) {
		image_xscale = sprite_get_width(spr_hexagon_pink) * (other.getAoe() + 1) / sprite_width
		image_yscale = sprite_get_height(spr_hexagon_pink) * (other.getAoe() + 1) / sprite_height
	}
	
	var varTileList = scr_get_tiles_within_range(getAoe(), varTile)
	for(i = 0; i < array_length(varTileList); i++) {
		var var_altitudes = [ALTITUDES.ground, ALTITUDES.invisible, ALTITUDES.air]
		for(k = 0; k < array_length(var_altitudes); k++) {
			var var_alt = var_altitudes[k]
			for(var j = 0; j < array_length(varTileList[i].occupants[? var_alt]); j++) {
				if(object_is_ancestor(varTileList[i].occupants[? var_alt][j].object_index, obj_unit)) {
					scr_apply_debuff(varTileList[i].occupants[? var_alt][j])
				}
			}
		}
	}
}


/**
 * Function Description
 */
function lifeDrainRightPerform(varTarget = undefined ) {
	owner.phase = UNIT_PHASES.channeling
	var varduration = getDuration()
	with(instance_create_depth(owner.x, owner.y, 0, obj_life_drain_animator)) {
		if(varTarget == undefined) {
			var var_alt = getAltPressed()
			target = array_first(global.clicked_tile.occupants[? var_alt])
		} 
		else
		{
			target = varTarget
		}
		owner = other
		x = (owner.owner.x + target.x) / 2;
		y = (owner.owner.y + target.y) / 2;
		alarm[0] = varduration  * game_get_speed(gamespeed_fps)
		image_xscale = point_distance(owner.owner.x, owner.owner.y, target.x, target.y) / sprite_width;
		image_angle = point_direction(owner.owner.x, owner.owner.y, target.x,  target.y);
		image_alpha = 0.8
		
		
	}
}

function iryoNinjutsuRightPerform() {
	owner.phase = UNIT_PHASES.channeling
	with(instance_create_depth(owner.x, owner.y, 0, obj_iryo_ninjutsu_animator)) {
		var var_alt = getAltPressed()
		target = array_first(global.clicked_tile.occupants[? var_alt])
		owner = other
		x = (owner.owner.x + target.x) / 2
		y = (owner.owner.y + target.y) / 2
		image_alpha = 0.7
	}
}

function shannaroRightPerform() {
	var tileXtrans = global.clicked_tile.tile_x - owner.tile.tile_x
	var tileYtrans = global.clicked_tile.tile_y - owner.tile.tile_y
	var moves = getAmount()[? "distance"][lvl - 1]
	var varTarget = array_first(global.clicked_tile.occupants[? ALTITUDES.ground])
	
	var accuracy_store = owner.accuracy
	owner.accuracy = accuracy
	var damage_store = owner.damage
	var amplification_store = owner.amplification_store
	owner.damage = getAmount()[? "damage"][lvl - 1]
	with(owner) {							
		scr_convert_damage_to_accuracy_included_damage(varTarget)
	}
	attackEffectWrapper(owner, varTarget, true)
	owner.damage = damage_store
	owner.accuracy = accuracy_store
	owner.amplification_store = amplification_store
	
	
	with(instance_create_depth(owner.x, owner.y, 0, obj_shannaro_animator)) {
		tile_translation_x = tileXtrans
		tile_translation_y = tileYtrans
		owner = other
		target = varTarget
		number_of_moves = moves
	}
}

function dispelRightPerform() {
	global.clicked_tile.reduceDebuffDuration(getAmount())
	global.clicked_tile.reduceBuffDuration(getAmount())
	for(var i = 0; i < array_length(global.clicked_tile.list_of_neighbours); i++) {
		global.clicked_tile.list_of_neighbours[i].reduceDebuffDuration(getAmount())
		global.clicked_tile.list_of_neighbours[i].reduceBuffDuration(getAmount())
	}
}

function abolishMagicRightPerform(varTile = global.clicked_tile) {
	varTile.reduceDebuffDuration(getAmount())
	varTile.reduceBuffDuration(getAmount())
}
function deathPactRightPerform(varTile = global.clicked_tile, varAlt = global.clicked_alt) {
	var varTarget = array_first(varTile.occupants[? varAlt])
	var healthpool = varTarget.HP * getAmount()
	owner.HP = min(owner.HP + healthpool, owner.max_HP)
	
	instance_create_depth(varTarget.x, varTarget.y, 0, obj_death_pact_animator, {owner : other, target : varTarget})
	
}
	
function spellToLeastAcceptableGoodness(spellEnum) {
	switch(spellEnum) {
		case SPELLS.silence : return 200
		case SPELLS.imba_heal : return 1
		case SPELLS.abolish_magic : return 25
		case SPELLS.cripple : return 40
		default : return 0
	}
}


function spellToIconPerform(spellenum) {
	switch(spellenum) {
		case SPELLS.defend : return method(undefined, defendIconPerform)
		case SPELLS.revive : return method(undefined, reviveIconPerform)
		case SPELLS.heal : return method(undefined, selectSwitchCursor)
		case SPELLS.buildBarracks : return method(undefined, selectSwitchCursor)
		case SPELLS.buildTempleOfOdin : return method(undefined, selectSwitchCursor)
		case SPELLS.buildArcaneSanctum : return method(undefined, selectSwitchCursor)
		case SPELLS.invisibility : return method(undefined, selectSwitchCursor)
		case SPELLS.holy_light : return method(undefined, selectSwitchCursor)
		case SPELLS.abilities : return method(undefined, abilitiesIconPerform)
		case SPELLS.sell : return method(undefined, sellIconPerform)
		case SPELLS.health_stone : return method(undefined, healthStoneIconPerform)
		case SPELLS.mana_stone : return method(undefined, manaStoneIconPerform)
		case SPELLS.spell_shield : return method(undefined, spellShieldIconPerform)
		case SPELLS.freeze : return method(undefined, selectSwitchCursor)
		case SPELLS.slow : return method(undefined, selectSwitchCursor)
		case SPELLS.polymorph : return method(undefined, selectSwitchCursor)
		case SPELLS.kawarimi_no_jutsu : return method(undefined, selectSwitchCursor)
		case SPELLS.ninjago : return method(undefined, ninjagoIconPerform)
		case SPELLS.earthshatter : return method(undefined, selectSwitchCursor)
		case SPELLS.katon_gokakyu_no_jutsu : return method(undefined, selectSwitchCursor)
		case SPELLS.death_coil : return method(undefined, selectSwitchCursor)
		case SPELLS.golden_dragon : return method(undefined, selectSwitchCursor)
		case SPELLS.vampiric_aura : return method(undefined, auraIconPerform)
		case SPELLS.locust_swarm : return method(undefined, locustIconPerform)
		case SPELLS.buildFootman : return method(undefined, performRecruit);
		case SPELLS.buildValkyrie : return method(undefined, performRecruit);
		case SPELLS.buildArcher : return method(undefined, performRecruit);
		case SPELLS.buildPriest : return method(undefined, performRecruit);
		case SPELLS.buildSorceress : return method(undefined, performRecruit);
		case SPELLS.buildDispel : return method(undefined, performRecruit);
		case SPELLS.buildImprovedBows : return method(undefined, performRecruit);
		case SPELLS.buildDefend : return method(undefined, performRecruit);
		case SPELLS.buildInvisibility : return method(undefined, performRecruit);
		case SPELLS.buildPolymorph : return method(undefined, performRecruit)
		case SPELLS.decloak : return method(undefined, decloakIconPerform)
		case SPELLS.dispel : return method(undefined, selectSwitchCursor)
		case SPELLS.unholy_aura : return method(undefined, auraIconPerform)
		case SPELLS.kai : return method(undefined, selectSwitchCursor)
		case SPELLS.iryo_ninjutsu : return method(undefined, selectSwitchCursorDeselect)
		case SPELLS.shannaro : return method(undefined, selectSwitchCursor)
		case SPELLS.flash_heal : return method(undefined, flashHealIconPerform)
		case SPELLS.haste : return method(undefined, hasteIconPerform)
		case SPELLS.soul_harvest : return function(){}
		case SPELLS.imba_heal : return function(){}
		case SPELLS.abolish_magic : return function(){}
	}
}

function spellToIconRightPerform(spellenum) {
	switch(spellenum) {
		case  SPELLS.health_stone : 
		case  SPELLS.mana_stone : 
		return method(undefined, itemRightPerform)
			
	}
}

function itemRightPerform() {
	var varname = string_replace_all(string_lower(name), " ", "_")
	var varitem = self
	var varowner = owner
	with(obj_hero) {
		if(id != varowner.id and owner == global.player and scr_get_distance(tile, varowner.tile) < 2) {
			

            // Remove it from the original inventory
           
			var varletters = ["z", "x", "c"]
			for(var i = 0; i < array_length(varletters); i++) {
				if(!ds_map_exists(buttonToSkill, varletters[i])) {
					recieveItem(varitem.Enum, varletters[i])
					with(varowner) {
						removeItem(varitem)
					}
					//var _index = array_get_index(varowner.skills, varitem);
			       // if (_index != -1) {
			        //    array_delete(varowner.skills, _index, 1);
			        //}
					//var newitem = createSpell(varitem.Enum, varletters[i])
					//newitem.lvl = 1
					//array_push(skills, newitem);
					//variable_instance_set(id, varname, newitem)
					//ds_map_delete(varowner.buttonToSkill, varletters[i])
					//variable_instance_set(varowner, varname, undefined)
					exit
				}
			}
		}
	}
}
function recieveItem(varEnum, varButton) {
	var newitem = createSpell(varEnum, varButton)
	newitem.lvl = 1
	var varname = string_replace_all(string_lower(newitem.name), " ", "_") 
	array_push(skills, newitem);
	variable_instance_set(id, varname, newitem)
}

function removeItem(itemstruct) {
	var _index = array_get_index(skills, itemstruct);
	if (_index != -1) {
		array_delete(skills, _index, 1);
	}
	var varname = string_replace_all(string_lower(itemstruct.name), " ", "_")
	ds_map_delete(buttonToSkill, itemstruct.letter)
	variable_instance_set(id, varname, undefined)
}

function hasteIconPerform() {
	if(cooldown_current == 0 and owner.mana >= getManaCost()) {
		scr_apply_buff(owner)
		instance_create_depth(owner.x, owner.y, owner.depth - 1, obj_haste_animator, {target : owner, owner : other})
	}
}

function flashHealIconPerform() {
	if(cooldown_current == 0) {
		var hpToHeal = min(owner.max_HP - owner.HP, owner.mana)
		owner.HP += hpToHeal
		owner.mana -= hpToHeal
		cooldown_current = getCooldown()
	}
}

function selectSwitchCursorDeselect() {
	if(instance_exists(obj_iryo_ninjutsu_animator)) {
		with(obj_iryo_ninjutsu_animator) {
			instance_destroy()
		}
	} else {
		selectSwitchCursor()
	}
}

function decloakIconPerform() {
	with(owner) {
		for(var i = 0; i < array_length(list_of_active_debuff_structs); i++) {
			with(list_of_active_debuff_structs[i]) {
				if(Enum == SPELLS.invisibility) {
					unapply()
					other.list_of_active_debuff_structs = array_filter(other.list_of_active_debuff_structs, function(value, index) {return value != other})
					//array_remove_value(other.list_of_active_debuff_structs, self)
					exit;
				}
			
			}
		}
	}
}

function locustIconPerform() {
	instance_create_depth(owner.owner.x, owner.owner.y, 0, obj_locust_animator, {owner : other})
}
function spellToShouldRightPerformLocal(spellEnum) {
	switch(spellEnum) {
		case SPELLS.invisibility : return method(undefined, invisibilityShouldRightPerform)
		case SPELLS.holy_light : return method(undefined, holyLightShouldRightShouldPerform)
		case SPELLS.golden_dragon : return method(undefined, goldenDragonShouldRightPerform)
		case SPELLS.spell_shield : return method(undefined, spellShieldShouldPerform)
		case SPELLS.heal : return method(undefined, healShouldRightPerformLocal)
		case SPELLS.slow : return method(undefined, slowShouldRightPerformLocal)
		case SPELLS.polymorph : return method(undefined, slowShouldRightPerformLocal)
		case SPELLS.freeze : return method(undefined, slowShouldRightPerformLocal)
		case SPELLS.kawarimi_no_jutsu : return method(undefined, healShouldRightPerformLocal)
		case SPELLS.shannaro : return method(undefined, slowShouldRightPerformLocal)
		case SPELLS.iryo_ninjutsu : return method(undefined, holyLightShouldRightShouldPerform)
		case SPELLS.imba_heal : return method(undefined, healShouldRightPerformLocal)
		default : return function() {return true}
	}
}

function spellToShouldIconPerformLocal(_Enum) {
	switch(_Enum) {
		case SPELLS.ninjago : return method(undefined, ninjagoIconShouldPerform)	
		default : return function() {return true}
	}
}


function slowShouldRightPerformLocal() {
	
	return array_first(global.clicked_tile.occupants[? ALTITUDES.ground]) != undefined and scr_is_enemies(owner, array_first(global.clicked_tile.occupants[? ALTITUDES.ground]))
}



function healShouldRightPerformLocal() {
	return array_first(global.clicked_tile.occupants[? global.clicked_alt]) != undefined and !scr_is_enemies(owner, array_first(global.clicked_tile.occupants[? global.clicked_alt]))
}

function carrionBeetleRightPerform(soul_to_raise) {
	raiseRightPerform(obj_carrion_beetle)
}

function raiseSkeletonRightPerform() {
	raiseRightPerform(obj_skeleton)
}

function goldenDragonRightPerform() {
	scr_make_room_for_instance_on_tile(global.clicked_tile, ALTITUDES.air)
	scr_instance_create_at_tile_with_owner(obj_golden_dragon, global.clicked_tile, owner.owner)
}

function raiseRightPerform(obj) {
	scr_make_room_for_instance_on_tile(global.clicked_tile, ALTITUDES.ground)
	scr_instance_create_at_tile_with_owner(obj, global.clicked_tile, owner.owner)
	instance_destroy(instance_nearest(global.clicked_tile._x, global.clicked_tile._y, obj_soul))
}

function darkSacrificeRightPerform(var_sacrifice) {
	var mana_conversion = amount[lvl - 1]
	with(owner) {
		mana = min(max_mana, mana + var_sacrifice.HP * mana_conversion)
	}
	instance_create_depth(var_sacrifice.x, var_sacrifice.y, var_sacrifice.depth, obj_dark_ritual_animator, {owner : other, target : var_sacrifice})
}

total_time_to_earthshatter_impact = 0
time_until_earthshatter_impact = 0
earthshatter_aoe = 2
earthshatter_stun_per_distance = []
array_push(earthshatter_stun_per_distance, 10, 5, 2)

function spellToShouldPerform(_spell) {
	switch(_spell) {
		case SPELLS.curse :
		case SPELLS.cripple : 
			return function() {
				with(owner) {
					return !(array_length(scr_find_enemies_within_range(other.range)) == 0)
				}
			}
		default : return true
	}
} 


function spellCanPerform() {
	with(owner) {
		var silenced = scr_is_debuffed(SPELLS.silence)
		var freezed = scr_is_debuffed(SPELLS.freeze)
		var polymorphed = scr_is_debuffed(SPELLS.polymorph)
		var sleeped = scr_is_debuffed(SPELLS.sleep)
	}
	var Disarmed = silenced or freezed or polymorphed or sleeped
	return (owner.mana == noone or owner.mana > getManaCost()) and cooldown_current == 0 and !Disarmed
}

function spellToCanPerformLocal(_spell) {
	switch(_spell) {
		case SPELLS.frost_nova : return function() {return owner.phase != UNIT_PHASES.frostNova}
		case SPELLS.life_drain : return function() {return owner.phase != UNIT_PHASES.channeling}
		case SPELLS.curse : return function() {return owner.altitude != ALTITUDES.invisible}
		case SPELLS.unholy_frenzy : return function() {return return lvl > 0 and owner.altitude != ALTITUDES.invisible}
		case SPELLS.cripple : return function() {return return lvl > 0 and owner.altitude != ALTITUDES.invisible}
		case SPELLS.dark_ritual : return function() {return lvl > 0 and owner.phase != "frost nova"}
		default : return function() {return true} 
	}
}

function buildBuildingRightPressed() {
	if(owner.owner.money >= getAmount() and scr_occupiable(global.clicked_tile, ALTITUDES.ground) and scr_get_distance(global.tile_selected, global.clicked_tile) <= range) {
		owner.owner.money -= getAmount()
		with(scr_instance_create_at_tile_with_owner(animator, global.clicked_tile, global.player)) {
			unfinished = 1
			build_progress = 0
			global.lille_skutt.is_building = id
		}	
	}
}
function reviveIconPerform() {
	if(owner.phase == UNIT_PHASES.reviving) {
		owner.action_bar = 0
	} else {
		with(owner) {
			scr_disblend_list(path)
			path = []
			target = noone
		}
		instance_create_depth(owner.x, owner.y, owner.depth + 1, animator, {owner : other})
	}
	owner.phase = owner.phase == UNIT_PHASES.reviving ? UNIT_PHASES.idle : UNIT_PHASES.reviving
}

function selectSwitchCursor() {
	if(global.selectedSpell != self) {
		cursor_sprite = cursor
		window_set_cursor(cr_none)
		global.selectedSpell = self
	} else {
		cursor_sprite = -1
		window_set_cursor(cr_default)
		global.selectedSpell = noone
	}
}

function goldenDragonShouldRightPerform() {
	return !instance_exists(obj_golden_dragon)
}
function invisibilityShouldIconPerform() {return global.player.sorceress_has_invisibility}



function healRightPerform(varTile = global.clicked_tile, varAltitude = global.clicked_alt) {
		
		var varTarget = array_first(varTile.occupants[? varAltitude])
		instance_create_depth(varTarget.x, varTarget.y, varTarget.depth - 1, obj_heal_animator, {target : varTarget, owner : other})
}


function abilitiesIconPerform() {
	global.hud.gui_display_abilities = !global.hud.gui_display_abilities
}

function sellIconPerform() {
	global.player.money += ds_map_find_value(global.map_object_to_costs, owner.object_index) * max(0, owner.HP / owner.max_HP)
	owner.HP = -1000;
}

function healthStoneIconPerform() {
	var amountMap = getAmount()
	var varHeal = array_first(amountMap[? "heal"])
	with(owner) {
		HP = min(max_HP, HP + varHeal)
		removeItem(other)
	}
}

function manaStoneIconPerform() {
	var amountMap = getAmount()
	var varRestore = array_first(amountMap[? "restoration"])
	with(owner) {
		mana = min(max_mana, HP + varRestore)
		removeItem(other)
	}
}

function spellShieldIconPerform() {
	owner.mana -= getManaCost();
	cooldown_current = getCooldown();
	instance_create_depth(owner.x, owner.y, owner.depth + 0.5, obj_spell_shield_animator, {owner : other})
}

function spellShieldShouldPerform() {
	return lvl > 0 and canPerform()
}

function auraIconPerform() {
	instance_create_depth(owner.x, owner.y, owner.depth + 1, animator, {owner : other})
}

function revivePerform() {
	with(instance_position(x, y, obj_soul_hero)) {
		if(revival_time_left_sec > 0) {
			revival_time_left_sec -= 1/game_get_speed(gamespeed_fps) * global.gamespeed
		}
	}
}

function sleepRightPerform() {
	scr_apply_debuff(array_first(global.clicked_tile.occupants[? global.clicked_alt]))
	array_first(global.clicked_tile.occupants[? global.clicked_alt]).phase = UNIT_PHASES.idle
	//instance_create_depth(varTarget.x, varTarget.y, varTarget.depth - 1, obj_sleep_animator, {owner : other, target : varTarget})
	//with(varTarget) {
	//	phase = UNIT_PHASES.sleep
	//	with(obj_unit) {
	//		if(target = varTarget) {
	//			target = noone
	//			phase = owner == global.enemy ? UNIT_PHASES.movement : UNIT_PHASES.idle
	//			action_bar = owner == global.enemy ? action_bar : 0
	//			destination = noone
	//		}
	//	}
	//	target = noone
	//	destination = noone
	//}
}

function freezeRightPerform(perputrator, victim) {
	scr_apply_debuff(array_first(global.clicked_tile.occupants[? ALTITUDES.ground]))
	array_first(global.clicked_tile.occupants[? ALTITUDES.ground]).phase = UNIT_PHASES.idle
}

function polymorphRightPerform(perputrator, victim) {
	scr_apply_debuff(array_first(global.clicked_tile.occupants[? global.clicked_alt]))
	array_first(global.clicked_tile.occupants[? global.clicked_alt]).phase = UNIT_PHASES.idle
}


function spellToPerform(spellEnum) {
	switch(spellEnum) {
		case SPELLS.buildDefend : return method(undefined, buildDefendPerform)
		case SPELLS.buildImprovedBows : return method(undefined, buildImprovedBowsPerform)
		case SPELLS.buildInvisibility : return method(undefined, buildInvisibilityPerform)
		case SPELLS.buildPolymorph : return method(undefined, buildPolymorphPerform)
		case SPELLS.buildDispel : return method(undefined, buildDispelPerform)
	}
}

function buildDispelPerform() {
	global.player.priest_has_dispel = 1
	with(obj_priest) {
		dispel.level_up()
		mana *= learnSpellManaMultiplicator
		max_mana *= learnSpellManaMultiplicator
		mana_regen_rate_per_sec *= learnSpellManaMultiplicator
	}
}

function buildPolymorphPerform() {
	global.player.sorceress_has_polymorph = 1
	with(obj_sorceress) {
		polymorph.level_up()
		mana *= learnSpellManaMultiplicator
		max_mana *= learnSpellManaMultiplicator
		mana_regen_rate_per_sec *= learnSpellManaMultiplicator
	}
}


function buildInvisibilityPerform() {
	global.player.sorceress_has_invisibility = 1
	with(obj_sorceress) {
		invisibility.level_up()
		mana *= learnSpellManaMultiplicator
		max_mana *= learnSpellManaMultiplicator
		mana_regen_rate_per_sec *= learnSpellManaMultiplicator
	}
	with(owner) {
		ds_map_delete(buttonToSkill,"a")
		ds_map_add(buttonToSkill,"a", polymoth)
	}
}

function buildDefendPerform() {
	global.player.footman_has_defend_upgrade = 1
	with(obj_footman) {
		defend.level_up()
	}
}

function buildImprovedBowsPerform() {	
	global.player.elven_archers_has_improved_bows = 1
	with(obj_elven_archer) {
		scr_update_range()
	}
}

function slowRightPerform(_victim = array_first(global.clicked_tile.occupants[? global.clicked_alt])) {
	scr_apply_debuff(_victim)
}

function cloakRightPerform(targeto) {
	with(targeto) {
		
	}
}

function invisibilityRightPerform(){
	scr_apply_debuff(array_first(global.clicked_tile.occupants[? global.clicked_alt]))
	with(obj_unit) {
		var var_altitudes = [ALTITUDES.ground, ALTITUDES.air, ALTITUDES.invisible]
		for(var i = 0; i < array_length(var_altitudes); i++) {
			var var_alt = var_altitudes[i]
			unit_detarget(array_first(global.clicked_tile.occupants[? var_alt]))
		}
	}
	with(array_first(global.clicked_tile.occupants[? global.clicked_alt])) {
		setAltitude(ALTITUDES.invisible)
		phase = UNIT_PHASES.idle
		action_bar = 0
	}
}

function frostNovaRightPerform(var_target_tile) {
	phase = "frost nova"
	var var_frost_nova = instance_create_layer(var_target_tile._x, var_target_tile._y, "tiles", obj_frost_nova_animator, {owner : other, target : var_target_tile})
	with(var_frost_nova) {
		depth -= 1
	}
}



function invisibilityShouldRightPerform() {
	if(global.clicked_alt == ALTITUDES.invisible) {
		return false
	}
	with(array_first(global.clicked_tile.occupants[? global.clicked_alt])) {
		return !scr_is_enemies(id, other.owner.id)
	}
	return false
}
	
function curseRightPerform(_unit = noone) {
	if(_unit == noone) {
		_unit = array_first(global.clicked_tile.occupants[? global.clicked_alt])
	}
	scr_apply_debuff(_unit)
	_unit.scr_update_accuracy()
}

function unholyFrenzyRightPerform(_unit = noone) {
	if(_unit == noone) {
		_unit = array_first(global.clicked_tile.occupants[? global.clicked_alt])
	}
	scr_apply_debuff(_unit)
}

function crippleRightPerform(_unit = noone) {
	if(_unit == noone) {
		_unit = array_first(global.clicked_tile.occupants[? global.clicked_alt])
	}
	scr_apply_debuff(_unit)
}

function earthshatterRightPerform() {
	show_debug_message("start earthshatrightperform")
	cooldown_current = getCooldown()
	owner.phase = UNIT_PHASES.earthshatter
	instance_create_depth(owner.x, owner.y, 500 - 1, animator, {target_tile : global.clicked_tile, owner : global.ida.earthshatter})
	show_debug_message("earthshater has run instance_create_depth")
}

function kawarimiRightPerform()	{
		owner.mana += getManaCost()
		cooldown_current = 0
	if(global.game.unit_to_kawarimi1 == noone) {
		var var_unit_to_kawarimi1 = array_first(global.clicked_tile.occupants[? global.clicked_alt])
		if(object_is_ancestor(var_unit_to_kawarimi1.object_index, obj_unit) and var_unit_to_kawarimi1.owner == global.player) {
			global.game.unit_to_kawarimi1 = var_unit_to_kawarimi1
			instance_create_depth(0, 0, var_unit_to_kawarimi1.depth + 1, animator, {owner : other})
		}
	} else {	
	var var_unit_to_kawarimi2 = array_first(global.clicked_tile.occupants[? global.clicked_alt])
	if(object_is_ancestor(var_unit_to_kawarimi2.object_index, obj_unit) and var_unit_to_kawarimi2.owner == global.player) {
		owner.mana -= getManaCost()
		cooldown_current = getCooldown()
		global.game.unit_to_kawarimi2 = var_unit_to_kawarimi2
		if(global.game.unit_to_kawarimi1 != global.game.unit_to_kawarimi2) {
			scr_swap_tile(global.game.unit_to_kawarimi1, global.game.unit_to_kawarimi2)
		}
		}
	}
}

function holyLightRightPerform() {
	var _target = array_first(global.clicked_tile.occupants[? global.clicked_alt])
	with(_target) {
		HP = min(max_HP, HP + other.getAmount())
	}
	instance_create_depth(_target.x, _target.y, _target.depth - 1, obj_holy_light_animator, {target : _target, owner : other})
}



function holyLightShouldRightShouldPerform() {
	if( !is_undefined(array_first(global.clicked_tile.occupants[? global.clicked_alt]))) {
		return !scr_is_enemies(owner, array_first(global.clicked_tile.occupants[? global.clicked_alt])) and owner.id !=  array_first(global.clicked_tile.occupants[? global.clicked_alt])
	} else {
		return false
	}
}
	
function defendIconPerform() {
	if(global.player.footman_has_defend_upgrade) {
		with(owner) {
			is_defending = !is_defending
			update_armor()
		}
	}
}

function performRecruit() {
	if(!owner.unfinished and canRecruit() and !array_contains(global.recruitedUpgrades, Enum)) {
		if(array_contains(global.recruitableUpgrades, Enum)) {
			array_delete(global.recruitableUpgrades, array_get_index(global.recruitableUpgrades, Enum), 1)
			array_push(global.recruitedUpgrades, Enum)
		}
		recruit()
	}
}



function recruit() { 
	global.player.money -= getAmount()
	array_push(owner.queue_list, letter)
}

function ninjagoIconPerform() {
	owner.mana -= getManaCost();
	cooldown_current = getCooldown();
	var var_ninjago = instance_create_layer(owner.x, owner.y, "air", obj_ninjago_animator, {owner : other})
}

function ninjagoIconShouldPerform() {
	return lvl > 0 and canPerform()
}

function heal_target(_target) {
	with(_target) {
		HP = min(max_HP, HP + other.getAmount())
	}
 }
 
 
 function katonGokakyuNoJutsuRightPerform() {
	var angle = angleToVaderstreck(point_direction(owner.x, owner.y, global.clicked_tile._x, global.clicked_tile._y)) 

	with(instance_create_depth(owner.tile._x, owner.tile._y, owner.depth, animator)) {
		owner = other
		image_angle = angle
		x += sprite_get_width(spr_hexagon_pink) / 3 * cos(angle * pi/180)
		y -= sprite_get_height(spr_hexagon_pink) / 3 * sin(angle * pi/180)
		speed = 4
		direction = angle;
	}
}

function angleToVaderstreck(angle) {
	var angles = [90, 270, NWA, SWA, NEA, NWA - 180]
	var closest_angle_dist = 1000;
	var i;
	for(i = 0; i < array_length(angles); i++) {
		if(abs(angles[i] - angle) < closest_angle_dist) {
			closest_angle_dist = abs(angles[i] - angle);
			var closest_index = i;
		}
	}
	return angles[closest_index];
}


function deathCoilRightPerform(_target) {
	var angle = angleToVaderstreck(point_direction(owner.x, owner.y, _target.x, _target.y))
	with(instance_create_depth(owner.tile._x, owner.tile._y, owner.depth, animator)) {
		owner = other
		target = _target
		image_angle = angle
		x += sprite_get_width(spr_hexagon_pink) / 3 * cos(angle * pi/180)
		y -= sprite_get_height(spr_hexagon_pink) / 3 * sin(angle * pi/180)
		speed = 4
		direction = angle;
	}
}
