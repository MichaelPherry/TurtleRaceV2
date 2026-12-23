extends Node2D

var user
var effect = false

func _ready():
	user.global_position.y += 1000
	user.sim_position.y = user.global_position.y
