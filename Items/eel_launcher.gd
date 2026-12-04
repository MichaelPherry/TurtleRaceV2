extends Node2D

@export var speed: float = 3000
var eel = preload("res://Items/projectiles/eel.tscn") 
var targets
var user
var bullet_amount = 1
var ground_trap = false
var user_keywords
	
func use_item(user_target):
	targets = user_target
	user_keywords = user.item_types["Gun"]
	user_keywords.append("Stun")

#I grab the amount of targets i want using projectile_amt in tick_controller
	for target in targets:
		var target_direction = (target.sim_position - global_position).normalized()
		var base_angle = target_direction.angle()
		for i in bullet_amount:
			var gun_projectile = eel.instantiate()
			var direction = base_angle
			gun_projectile.user = user
			gun_projectile.target = target
			gun_projectile.global_position = user.global_position
			gun_projectile.direction = direction
			gun_projectile.keyword_attributes = user_keywords
			get_tree().current_scene.add_child(gun_projectile)
			await Inventory.wait_ticks(user, 0.2)
