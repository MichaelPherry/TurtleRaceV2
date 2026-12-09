extends Node

var user
var effect = false
var second_reduced = 1

func _ready():
	user.left_cd_reducer += second_reduced
	user.right_cd_reducer += second_reduced
	user.head_cd_reducer += second_reduced
	user.shell_cd_reducer += second_reduced
	user.legs_cd_reducer += second_reduced
