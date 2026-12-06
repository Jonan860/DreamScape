dialogue_number = 0
dialogue_phase_number = 0
dialogue_number_sakura_rescue = 0
dialogue_phase_number_sakura_rescue = 0
global.dialogue = id
global.ida_dialogue = instance_create_depth(camera_get_view_width(view_camera[0])/2, 7/8 * camera_get_view_height(view_camera[0]), 0, obj_speaker)
global.lille_skutt_dialogue = instance_create_depth(camera_get_view_width(view_camera[0])/2, 7/8 * camera_get_view_height(view_camera[0]), 0, obj_speaker)
global.nils_dialogue = instance_create_depth(camera_get_view_width(view_camera[0])/2, 7/8 * camera_get_view_height(view_camera[0]), 0, obj_speaker)
global.sakura_dialogue = instance_create_depth(camera_get_view_width(view_camera[0])/2, 7/8 * camera_get_view_height(view_camera[0]), 0, obj_speaker)
global.lich_dialogue = instance_create_depth(camera_get_view_width(view_camera[0])/2, 7/8 * camera_get_view_height(view_camera[0]), 0, obj_speaker)
global.dread_lord_dialogue = instance_create_depth(camera_get_view_width(view_camera[0])/2, 7/8 * camera_get_view_height(view_camera[0]), 0, obj_speaker)
global.crypt_lord_dialogue = instance_create_depth(camera_get_view_width(view_camera[0])/2, 7/8 * camera_get_view_height(view_camera[0]), 0, obj_speaker)
global.jonathan_dialogue = instance_create_depth(camera_get_view_width(view_camera[0])/2, 7/8 * camera_get_view_height(view_camera[0]), 0, obj_speaker)
global.skalman_dialogue = instance_create_depth(camera_get_view_width(view_camera[0])/2, 7/8 * camera_get_view_height(view_camera[0]), 0, obj_speaker)
global.sylvanas_dialogue = instance_create_depth(camera_get_view_width(view_camera[0])/2, 7/8 * camera_get_view_height(view_camera[0]), 0, obj_speaker)


with(global.ida_dialogue) {
	owner = global.ida
	sound = sound_ida
	priority = 1
}
with(global.lille_skutt_dialogue)
{
	owner = global.lille_skutt
	sound = sound_lille_skutt
	priority = 3
}
with(global.nils_dialogue)
{
	owner = global.nils
	sound = sound_nils
	priority = 2
}

with(global.sakura_dialogue)
{
	owner = global.sakura
	priority = 4
}

with(global.lich_dialogue) {
	sprite = spr_lich
	sound = sound_lich
}

with(global.dread_lord_dialogue) {
	sprite = spr_dreadlord
	sound = sound_dreadlord_as_the_dark_lord_said
}

with(global.jonathan_dialogue) {
	sprite = spr_jonathan
	priority = 6
}

with(global.sylvanas_dialogue) {
	sprite = spr_sylvanas
	priority = 5
}

with(global.crypt_lord_dialogue) {
	sprite = spr_crypt_lord
}

with(global.skalman_dialogue) {
	sprite = spr_skalman
}


insert_sakura_dialog = function(speaker, txt, audience, sound) {
	array_push(list_of_sakura_speaker, speaker)
	array_push(list_of_sakura_strings, txt)
	array_push(list_of_audience_sakura, audience)
	array_push(list_of_sound_sakura, sound)
}

insert_dialog = function(speaker, txt, audience, sound) {
	array_push(list_of_dialogue_speaker, speaker)
	array_push(list_of_dialogue_strings, txt)
	array_push(list_of_audience, audience)
	array_push(list_of_sound, sound)
}

list_of_dialogue_strings = []
list_of_dialogue_speaker = []
list_of_audience = []
list_of_sound = []



insert_dialog(global.ida_dialogue, "... Lille-skutt?", global.lille_skutt_dialogue, global.ida_dialogue.sound)
insert_dialog(global.lille_skutt_dialogue, "Hjälp! Nils har blivit uppäten av en jätteödla! och en armé av ghoulisar är på väg hit från norr", global.ida_dialogue, global.lille_skutt_dialogue.sound)
insert_dialog(global.ida_dialogue, "... Nils? ... Vad gör han här? Vad är det här för ställe?", global.lille_skutt_dialogue, global.ida_dialogue.sound)
insert_dialog(global.lille_skutt_dialogue, "Du måste sätta igång produktionen av soldater från barracken!", global.ida_dialogue, global.lille_skutt_dialogue.sound)
insert_dialog(global.ida_dialogue, "En dröm! Ja det är en dröm!", global.lille_skutt_dialogue, global.ida_dialogue.sound)

insert_dialog(global.nils_dialogue, "Tack Ida! Kolla jag hitta en sten!", global.ida_dialogue, global.nils_dialogue.sound)
insert_dialog(global.ida_dialogue, "Slay!", global.nils_dialogue, global.ida_dialogue.sound)

insert_dialog(global.lich_dialogue, "I lichkungens namn, det är wraps för er!", global.ida_dialogue, global.lich_dialogue.sound)
insert_dialog(global.lille_skutt_dialogue, "Omg, det är Kel'thusad. Han har imba AOE damage. Vi är så cooked!", global.ida_dialogue, global.lille_skutt_dialogue.sound)

insert_dialog(global.dread_lord_dialogue,"The Dark Lord sa ju att du skulle pull up, no cap. Din resa tar slut här, bror. Helt cooked och fryser ihjäl på världens tak, och bara döden kvar som kan droppa loren om hur du blev helt raderad.!", global.ida_dialogue, global.dread_lord_dialogue.sound )
insert_dialog(global.lille_skutt_dialogue, "Oj vad hemsk det är en dreadlord, än sån får en att gå och lägga sig tidigt fast man inte vill sova. Det är fruktansvärt!", global.ida_dialogue, global.lille_skutt_dialogue.sound)

insert_dialog(global.crypt_lord_dialogue, "Ni är så rökta!", global.ida_dialogue, sound_crypt_lord_oblivion)
insert_dialog(global.lille_skutt_dialogue, "Fy bubblan! Det är Anub'arak Kingen över Azjol-Nerub. Se upp för hans taggiga rustning och creepiga insektsgäng!", global.crypt_lord_dialogue, sound_lille_skutt)
 
insert_dialog(global.jonathan_dialogue, "I'm him!", global.ida_dialogue, sound_lich_king_its_is_i)
insert_dialog(global.lille_skutt_dialogue, "Åh kära nån då det är lich kingen! Nu är vi är beyond cooked!", global.jonathan_dialogue, sound_lille_skutt)
insert_dialog(global.sakura_dialogue, "Åh vad stilig han är!", global.jonathan_dialogue, sound_sakura_vad_stilig_han_ar)
insert_dialog(global.ida_dialogue, "Det där är inte nån lich kung. Det är Jonathan!", global.lille_skutt_dialogue, sound_ida)
insert_dialog(global.nils_dialogue, "Jonathan! Vad gör han här?", global.ida_dialogue, sound_nils)
insert_dialog(global.ida_dialogue, "Vi måste va i nåt av hans hemmagjorda spel!", global.nils_dialogue, sound_ida)
insert_dialog(global.nils_dialogue, "Ja, såklart", global.ida_dialogue, sound_nils)
insert_dialog(global.lille_skutt_dialogue, "Herre Gud, min skapare!", global.jonathan_dialogue, sound_lille_skutt)
insert_dialog(global.ida_dialogue, "Ja, Lille-Skutt, det är din skapare, din gud!", global.lille_skutt_dialogue, sound_ida)
insert_dialog(global.nils_dialogue, "Men nu är det dags at slakta din gud!", global.lille_skutt_dialogue, sound_nils)
insert_dialog(global.sakura_dialogue, "Kolla! Vem är den söta tjejen brevid lich... eh Jonathan. Jag är så avundjuk!", global.sylvanas_dialogue, sound_sakura_sota_tjejen)
insert_dialog(global.lille_skutt_dialogue, "Det är Sylvanas, banshee drottningen! \n Hon måste blivit förförd av Jonathans gudomliga skönhet!", global.sylvanas_dialogue, sound_lille_skutt)
insert_dialog(global.sakura_dialogue, "Förståeligt!", global.lille_skutt_dialogue, sound_sakura_forstaeligt)
insert_dialog(global.ida_dialogue, "Du missförstår dig Lille-Skutt!", global.lille_skutt_dialogue, sound_ida)
insert_dialog(global.sylvanas_dialogue, "Förgör dem alla!", global.jonathan_dialogue, sound_sylvanas_let_none_survive)
insert_dialog(global.jonathan_dialogue, "Okej älskling <3!", global.sylvanas_dialogue, sound_jonathan_simping)
insert_dialog(global.nils_dialogue, "Det är Jonathan som simpar för Sylvanas!", global.lille_skutt_dialogue, sound_nils)

insert_dialog(global.lille_skutt_dialogue, "Vi gjorde det! Vi dödade gud, vi är godslayers!", global.ida_dialogue, sound_lille_skutt)
insert_dialog(global.nils_dialogue, "Hmm, men vi är fortfarande kvar i drömmen. Undrar om vi nånsin kommer vakna igen!", global.ida_dialogue, sound_nils)
insert_dialog(global.lille_skutt_dialogue, "Kära nån då! Hur ska ni då komma hem till eran värld!", global.ida_dialogue, sound_lille_skutt)
insert_dialog(global.skalman_dialogue, "Elementärt kära Skutt! Det finns en sägen om ett orakel kapabel till mirakel. Jag har utfört diverse observationer:", global.lille_skutt_dialogue, sound_skalman_oracle)
insert_dialog(global.skalman_dialogue, "Igår såg jag månen lysa över Skåne. Då ringde matochsovklockan och jag tog en marsbar till kaffet. Mars har två månar och Venus är andra klotet från solen.", global.lille_skutt_dialogue, sound_skalman_huff_puff)
insert_dialog(global.lille_skutt_dialogue, "Åh, Oraklet bor på Venus!", global.skalman_dialogue, sound_lille_skutt)
insert_dialog(global.skalman_dialogue, "Just, precis Lille-Skutt. Jag är bergsäker!", global.lille_skutt_dialogue, sound_skalman_precily)
insert_dialog(global.lille_skutt_dialogue, "Men hur ska vi ta oss till Venus?", global.skalman_dialogue, sound_lille_skutt)
insert_dialog(global.skalman_dialogue, "Det är chill, Skutte! Jag har en rymdraket i skalet just för ett sånt här tillfälle!", global.lille_skutt_dialogue, sound_skalman_im_redy)
insert_dialog(global.sakura_dialogue, "Jag stannar här, ha det så bra ni tre!", global.ida_dialogue, sound_sakura_ha_det_sa_bra)
insert_dialog(global.skalman_dialogue, "Håll i er för bövelen! Och kör försiktigt!", global.ida_dialogue, sound_skalman_earth_mother)


list_of_dialogue_numbers_where_dialogue_change_to_battle_phase = [99,99,99,99,99,99]//[5, 7, 9, 11, 13, 30]






list_of_sakura_strings = []
list_of_sakura_speaker = []
list_of_audience_sakura = []
list_of_sound_sakura = []


insert_sakura_dialog(global.sakura_dialogue, "Hjälpuuu! Trollisarna planereraru att äta uppu miggu till kvällsmattu, desuuu nee!!", global.ida_dialogue, sound_sakura_hjalp)
insert_sakura_dialog(global.ida_dialogue, "Hmm, jag ska tänka på det.", global.sakura_dialogue, global.ida_dialogue.sound)
insert_sakura_dialog(global.sakura_dialogue, "Hejjju! Jaggu heteru Sakura! Jag äru en ninjisu! Sommu tacku för att niii räddade miggu kommeru jaggu att hjälpa eru, desu!", global.ida_dialogue, sound_sakura_tack)
insert_sakura_dialog(global.nils_dialogue, "Lit.", global.ida_dialogue, global.nils_dialogue.sound)
//sus
//viba
//cringe
//rizz
list_of_dialogue_numbers_where_dialogue_change_to_battle_phase_sakura_rescue = [2, 4]




save = function() {
	var s = {}
	s.dialogue_number = dialogue_number
	s.dialogue_number_sakura_rescue = dialogue_number_sakura_rescue
	s.dialogue_phase_number = dialogue_phase_number
	s.dialogue_phase_number_sakura_rescue = dialogue_phase_number_sakura_rescue
	s.x = x
	s.y = y
	return s
}

load = function(s) {
	dialogue_number = s.dialogue_number
	dialogue_number_sakura_rescue = s.dialogue_number_sakura_rescue
	dialogue_phase_number = s.dialogue_phase_number
	dialogue_phase_number_sakura_rescue = s.dialogue_phase_number_sakura_rescue
	x = s.x
	y = s.y
}