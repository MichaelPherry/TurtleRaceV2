extends Node2D
var effect = false
var user
var inc_amt = 2

var stock_vals = {
	"stk1": 0,
	"stk2": 0,
	"stk3": 0,
	"stk4": 0
}

var stock_to_id = {
	"stk1": Inventory.stock1_turt,
	"stk2": Inventory.stock2_turt,
	"stk3": Inventory.stock3_turt,
	"stk4": Inventory.stock4_turt
}


func _ready():
	for id in Inventory.id_list:
		stock_vals["stk1"] += Inventory.server_turtles[id]["econ"]["stock1"]
		stock_vals["stk2"] += Inventory.server_turtles[id]["econ"]["stock2"]
		stock_vals["stk3"] += Inventory.server_turtles[id]["econ"]["stock3"]
		stock_vals["stk4"] += Inventory.server_turtles[id]["econ"]["stock4"]
	
	var highest_stock = stock_vals.values().max()
	var highest_stock_list = []
	
	for stk in stock_vals:
		if stock_vals[stk] == highest_stock:
			highest_stock_list.append(stk)
	
	if len(highest_stock_list) > 1:
		return
	
	var peoples_champ = await get_player(stock_to_id[highest_stock_list[0]])
	if peoples_champ == null:
		return
	peoples_champ.acceleration *= inc_amt
	peoples_champ.resilience *= inc_amt
	#peoples_champ.max_speed *= 2
	#peoples_champ.fire_rate *= 2
	#peoples_champ.projectile_speed *= 2
	#peoples_champ.luck *= 2

func get_player(id):
	if Inventory.boss_or_reg == "boss":
		while get_tree().get_nodes_in_group("players").size() < len(Inventory.id_list):
			await get_tree().process_frame
		var turtle = get_tree().get_nodes_in_group("players")
		if turtle.id == id:
			return turtle
		else:
			return null
	else:
		while get_tree().get_nodes_in_group("players").size() < len(Inventory.id_list):
			await get_tree().process_frame
		var turtles = get_tree().get_nodes_in_group("players")
		for turtle in turtles:
			if turtle.id == id:
				return turtle
