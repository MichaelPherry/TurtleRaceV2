extends Node

var accel_mult = 2
var max_speed_mult = 2
var user
var flight_time = 5
var effect = true
var orig_max_speed

func _process(delta):
	pass

func activate_effect():
	user.head_active = true
	orig_max_speed = user.max_speed
	user.grounded = false
	user.acceleration *= accel_mult
	user.max_speed *= max_speed_mult
	
	await Inventory.wait_ticks(user, flight_time)
	user.acceleration /= accel_mult
	user.max_speed /= max_speed_mult
	user.head_cooldown = user.head.cooldown
	user.grounded = true
	user.head_active = false
