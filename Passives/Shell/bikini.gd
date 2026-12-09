extends Node

var user
var effect = false
var miss_percent = 10

func _ready():
	user.dodge_percent = user.luck * miss_percent
