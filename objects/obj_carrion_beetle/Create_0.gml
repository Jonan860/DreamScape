
event_inherited()

summon_time_left = noone
max_summon_time = noone
movement_cost = 3 * room_speed
attack_cost = 1.5 * room_speed
max_action_bar = 3 * room_speed
action_bar = 0
range = 1
HP = 100
max_HP = 100
HP_regeneration_rate = 0.1
damage = 10
base_armor = 3//[3, 1, 0]
armor = base_armor
//armor_coverage = [50, 25, 25]
accuracy = 0.5
base_accuracy = accuracy
evasiveness = 0.3
target = noone
altitude = ALTITUDES.ground

attack_animator = obj_horn_attack

ai = function() {}
attack_target = method(undefined, scr_attack_target_meelee)

