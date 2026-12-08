event_inherited()
altitude = ALTITUDES.ground
movement_cost = 3 * room_speed
attack_cost = 1.5 * room_speed
max_action_bar = 3 * room_speed
action_bar = 0
range = 1
HP = 100
max_HP = 100
HP_regeneration_rate = 0.1
damage = 10
base_armor = 2 //[2, 0]
armor = base_armor
//armor_coverage = [50, 50]
piercing = 1
accuracy = 0.5
base_accuracy = accuracy
evasiveness = 0.25
target = noone

attack_animator = obj_sword_attack

attack_target = method(undefined, scr_attack_target_meelee)

ai = function() {}



