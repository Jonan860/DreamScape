if(room = room_map and global.is_loading == false) {
	if(wave_number <= array_length(enemies_wave_length_list) - 1) {
		var var_color = draw_get_color()
		draw_set_color(c_white)
		draw_text_ext_transformed(camera_get_view_width(view_camera[0]) / 10, camera_get_view_height(view_camera[0]) / 30, "Next wave: " + string(floor(enemies_wave_length_list[wave_number] - enemies_wave_timer)), 128, 128, 2, 2, 0)
		draw_set_color(var_color)
	}
	if(global.nils.eaten) {
		var x1 = camera_get_view_width(view_camera[0]) - camera_get_view_width(view_camera[0]) / 4
		var y1 = camera_get_view_height(view_camera[0]) / 16
		var x2 = camera_get_view_width(view_camera[0]) - camera_get_view_width(view_camera[0]) / 16
		var y2 = camera_get_view_height(view_camera[0]) / 16 + camera_get_view_height(view_camera[0]) / 32
		var amount = global.nils.HP / global.nils.max_HP * 100
		draw_healthbar(x1, y1, x2, y2, amount, c_black, c_red, c_green, 0, 0, 0)
	}

	if(phase == GAME_PHASES.dialogue) {
		with(global.dialogue) {
			var var_upper_left_corner_x = camera_get_view_x(view_camera[0])
			var var_upper_left_corner_y = camera_get_view_y(view_camera[0])
			switch(global.game.dialogue_phase) {
				case DIALOGUE_PHASES.main : 
					string_to_draw = list_of_dialogue_strings[dialogue_number];
					var var_speaker = list_of_dialogue_speaker[dialogue_number]; 
					var var_audience = list_of_audience[dialogue_number]; break;
				case DIALOGUE_PHASES.sakura_rescue : 
					string_to_draw = list_of_sakura_strings[dialogue_number_sakura_rescue];
					var var_speaker = list_of_sakura_speaker[dialogue_number_sakura_rescue]; 
					var var_audience = list_of_audience_sakura[dialogue_number_sakura_rescue]; break;
			}
			draw_sprite(spr_dialogue_box, -1, x, y)
			var var_oldvalign = draw_get_valign()
			var var_oldhalign = draw_get_halign()
			draw_set_valign(fa_middle)
			draw_set_halign(fa_center)
			var var_string_height = string_height("hej")
			var var_string_width = sprite_get_width(spr_dialogue_box)
			draw_text_ext_transformed(x, y, string_to_draw, var_string_height, var_string_width / 2, 2, 2, 0)
			draw_set_valign(var_oldvalign)
			draw_set_halign(var_oldhalign)
			
			var side_character_offset = 2 * sprite_get_width(spr_dialogue_box)
			var x_offset_speaker = var_speaker.priority < var_audience.priority ? 0: side_character_offset
			
			with(var_speaker) {
				var var_sprite =  owner == noone ? sprite : owner.sprite_index
				draw_sprite_ext(var_sprite, 0, x + x_offset_speaker, y, sprite_width/ sprite_get_width(var_sprite),  sprite_height / sprite_get_height(var_sprite), 0, c_white, 1)
			}
			
		
			var x_offset_audience = var_speaker.priority < var_audience.priority ? side_character_offset : 0
			
			with(var_audience) {	
				var var_sprite =  owner == noone ? sprite : owner.sprite_index
				image_blend = c_gray
				draw_sprite_ext(var_sprite, 0, x + x_offset_audience, y, sprite_width / sprite_get_width(var_sprite),  sprite_height / sprite_get_height(var_sprite), 0, image_blend, 1)
				image_blend = c_white
			}
			
		}
	}

}


