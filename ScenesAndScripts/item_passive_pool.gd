extends Node

var appendages = ["arm", "head", "shell", "legs"]
var all_buffs = ["ankle_weights", "barbell", "dumbell", "kettlebell", "punching_bag", "resistance_band"]
var all_items = {
	"arm": ["fissile_cannon", "bear_trap", "machine_gun", "boomerang", "eel", "foam_finger"],
	"head": ["propreller", "bunny_ears", "dunce_hat", "m1_helmet", "kings_crown", "halo", "cyborg_eye", "hairline", "lightbulb"],
	"shell": ["ammo_belt", "battery", "streaker_leaf", "suit", "angel_wings", "bikini", "chest_hair", "i'm_with_stupid"],
	"legs": ["rollerskates", "cinderblocks", "rocketboots", "dress_shoes"]
}

var mud = ["propreller", "kings_crown", "cinderblocks", "rocketboots"]
var pond = ["suit", "ammo_belt", "dunce_hat", "machine_gun", "roller_skates"]
var river = ["m1_helmet", "fissible_cannon", "angel_wings", "bunny_ears"]
var sea = ["halo", "bear_trap", "streaker_leaf"]
var ocean = ["cyborg_eye"]

var total_pool

func _ready():
	total_pool = all_items.duplicate(true)
	
func arm(item):
	match item:
		"fissile_cannon":
			return load("res://Items/fissile_cannon.tres")
		"mystery_item":
			return load("res://Items/mystery_item.tres")
		"bear_trap":
			return load("res://Items/bear_trap.tres")
		"machine_gun":
			return load("res://Items/machine_gun.tres")
		"boomerang":
			return load("res://Items/boomerang.tres")
		"eel":
			return load("res://Items/eel.tres")
		"foam_finger":
			return load("res://Items/foam_finger.tres")

func head(item):
	match item:
		"propreller":
			return load("res://Passives/Head/propreller.tres")
		"bunny_ears":
			return load("res://Passives/Head/bunny_ears.tres")
		"dunce_hat":
			return load("res://Passives/Head/dunce_hat.tres")
		"m1_helmet":
			return load("res://Passives/Head/m1_helmet.tres")
		"kings_crown":
			return load("res://Passives/Head/kings_crown.tres")
		"halo":
			return load("res://Passives/Head/halo.tres")
		"cyborg_eye":
			return load("res://Passives/Head/cyborg_eye.tres")
		"clown_wig":
			return load("res://Passives/Head/clown_wig.tres")
		"hairline":
			return load("res://Passives/Head/hairline.tres")
		"lightbulb":
			return load("res://Passives/Head/lightbulb.tres")
		"mohawk":
			return load("res://Passives/Head/mohawk.tres")

func shell(item):
	match item:
		"ammo_belt":
			return load("res://Passives/Shell/ammo_belt.tres")
		"battery":
			return load("res://Passives/Shell/battery.tres")
		"streaker_leaf":
			return load("res://Passives/Shell/streaker_leaf.tres")
		"suit":
			return load("res://Passives/Shell/suit.tres")
		"angel_wings":
			return load("res://Passives/Shell/angel_wings.tres")
		"bikini":
			return load("res://Passives/Shell/bikini.tres")
		"chest_hair":
			return load("res://Passives/Shell/chest_hair.tres")
		"i'm_with_stupid":
			return load("res://Passives/Shell/stupid_shirt.tres")
		
func legs(item):
	match item:
		"rollerskates":
			return load("res://Passives/Legs/rollerskates.tres")
		"cinderblocks":
			return load("res://Passives/Legs/cinderblocks.tres")
		"rocketboots":
			return load("res://Passives/Legs/rocketboots.tres")
		"dress_shoes":
			return load("res://Passives/Legs/dress_shoes.tres")

func stat_buff(buff):
	match buff:
		"ankle_weights":
			return load("res://StatBuffs/ankle_weight.tres")
		"barbell":
			return load("res://StatBuffs/barbell.tres")
		"dumbell":
			return load("res://StatBuffs/dumbell.tres")
		"kettlebell":
			return load("res://StatBuffs/kettlebell.tres")
		"punching_bag":
			return load("res://StatBuffs/punching_bag.tres")
		"resistance_band":
			return load("res://StatBuffs/resistance_band.tres")
