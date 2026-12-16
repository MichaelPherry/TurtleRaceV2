extends CanvasLayer

@onready var button = $Button

var parent_scene
func _ready():
	get_node("AnimationPlayer").play("TransIn")
	parent_scene = get_parent().name
	if NetworkManager.on_or_offline == "online":
		button.visible = false
	else:
		button.visible = true
	
func _on_button_button_down() -> void:
	if parent_scene == "Boss":
		NetworkManager.send_message("start_race_after_boss", "start_race_after_boss")
		
	elif parent_scene == "Main":
		Inventory.local_turtle[NetworkManager.sessionID]["econ"]["gold"] += 10
		Inventory.race_started = false
		get_node("AnimationPlayer").play("TransOut")
		await get_tree().create_timer(1.0).timeout
		Inventory.round_counter += 1
		while Inventory.round_result_signal == false:
			pass
		if Inventory.rounds % 1 == 0:
			get_tree().change_scene_to_file("res://ScenesAndScripts/stocks.tscn")
		else:
			get_tree().change_scene_to_file("res://ScenesAndScripts/gym.tscn")
		Inventory.round_result_signal = false

func server_move():
	if parent_scene == "Boss":
		if Inventory.gameover:
			NetworkManager.room.send_message("gameover", "gameover")
			NetworkManager.room.left.connect(_on_room_left)
		else:
			NetworkManager.send_message("start_race_after_boss", "start_race_after_boss")
		
	elif parent_scene == "Main":
		Inventory.local_turtle[NetworkManager.sessionID]["econ"]["gold"] += 10
		Inventory.race_started = false
		get_node("AnimationPlayer").play("TransOut")
		await get_tree().create_timer(1.0).timeout
		while Inventory.round_result_signal == false:
			pass
		if Inventory.rounds % 1 == 0:
			get_tree().change_scene_to_file("res://ScenesAndScripts/stocks.tscn")
		else:
			get_tree().change_scene_to_file("res://ScenesAndScripts/gym.tscn")
		Inventory.round_result_signal = false

func _on_room_left(code, reason):
	get_tree().change_scene_to_file("res://Client/mainmenu.tscn")
