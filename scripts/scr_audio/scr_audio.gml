function scr_audio() {
	var var_any_music_is_playing = 0
	for(var i = 0; i <= array_length(list_jukebox) - 1; i++) {
		var var_music = list_jukebox[i]
		if(audio_is_playing(var_music)) {
			var_any_music_is_playing = 1
			break;
		}
	}

	if(!var_any_music_is_playing) {
		var var_number = irandom(array_length(list_jukebox) - 1)
		var var_music_to_play = list_jukebox[var_number]
		audio_play_sound(var_music_to_play, 0, 0)
	}
	
	audio_stop_all() //debug comfort
}

function scr_audio_ducking() {
    var _target_volume = 1;

    // Check if dialogue is playing
    for(var i = 0; i <= array_length(list_dialogues_sounds - 1); i++) {
		var var_music = list_dialogues_sounds[i]
		if(audio_is_playing(var_music)) {
			_target_volume = 0.2;
		}
    }

    // Smoothly transition the music volume
    for (var i = 0; i < array_length(list_jukebox); i++) {
        var _music = list_jukebox[i];

        if (audio_is_playing(_music)) {
            var _current = audio_sound_get_gain(_music);

            audio_sound_gain(_music, lerp(_current, _target_volume, 0.05), 0);
        }
    }
}