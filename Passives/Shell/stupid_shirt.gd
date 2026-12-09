extends Node2D

var effect = false
var user
var number_one
var reduce_amount = 0.75

func _ready():
	var players = []
	while len(players) < len(Inventory.id_list):
		await get_tree().create_timer(0.1).timeout
		players = get_tree().get_nodes_in_group("racing")
	var highest_wins = 0
	
	for player in players:
		if Inventory.server_turtles[player.id]["results"]["first"] > highest_wins or highest_wins == 0:
			number_one = player
			highest_wins = Inventory.server_turtles[player.id]["results"]["first"]
	
	number_one.max_speed *= reduce_amount
	
