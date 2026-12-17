extends Control

@onready var master_slider = $Panel/MarginContainer/VBoxContainer/HBoxContainer/MusicVolumeSlider
@onready var background_slider = $Panel/MarginContainer/VBoxContainer/HBoxContainer3/BackgoundVolumeSlider
@onready var lead_slider = $Panel/MarginContainer/VBoxContainer/HBoxContainer2/LeadVolumeSlider
@onready var soundeffect_slider = $Panel/MarginContainer/VBoxContainer/HBoxContainer4/SoundEffectVolume

var start_vol = 50

func _ready():
	master_slider.value = start_vol
	master_slider.value_changed.connect(music_volume_changed.bind("Master"))
	background_slider.value = start_vol
	background_slider.value_changed.connect(music_volume_changed.bind("Background"))
	lead_slider.value = start_vol
	lead_slider.value_changed.connect(music_volume_changed.bind("Lead"))
	soundeffect_slider.value = start_vol
	soundeffect_slider.value_changed.connect(music_volume_changed.bind("SoundEffects"))
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	process_mode = Node.PROCESS_MODE_PAUSABLE

func music_volume_changed(value, bus):
	var bus_index = AudioServer.get_bus_index(bus)
	var volume_db = linear_to_db(value / 100.0)
	AudioServer.set_bus_volume_db(bus_index, volume_db)


func _on_music_volume_slider_value_changed(value: float) -> void:
	$Panel/MarginContainer/VBoxContainer/HBoxContainer/Percent.text = str(int(value)) + "%"
	var bus_index = AudioServer.get_bus_index("Master")
	var volume_db = linear_to_db(value / 100.0)
	AudioServer.set_bus_volume_db(bus_index, volume_db)


func _on_backgound_volume_slider_value_changed(value: float) -> void:
	$Panel/MarginContainer/VBoxContainer/HBoxContainer3/Percent.text = str(int(value)) + "%"
	var bus_index = AudioServer.get_bus_index("Background")
	var volume_db = linear_to_db(value / 100.0)
	AudioServer.set_bus_volume_db(bus_index, volume_db)


func _on_lead_volume_slider_value_changed(value: float) -> void:
	$Panel/MarginContainer/VBoxContainer/HBoxContainer2/Percent.text = str(int(value)) + "%"
	var bus_index = AudioServer.get_bus_index("Lead")
	var volume_db = linear_to_db(value / 100.0)
	AudioServer.set_bus_volume_db(bus_index, volume_db)

func _on_sound_effect_volume_value_changed(value: float) -> void:
	$Panel/MarginContainer/VBoxContainer/HBoxContainer4/Percent.text = str(int(value)) + "%"
	var bus_index = AudioServer.get_bus_index("SoundEffects")
	var volume_db = linear_to_db(value / 100.0)
	AudioServer.set_bus_volume_db(bus_index, volume_db)

func _on_global_button_pressed() -> void:
	if $Panel.visible == false:
		$Panel.visible = true
		MusicManager.play_effect("button_click")
		
		
		mouse_filter = Control.MOUSE_FILTER_STOP
	else:
		$Panel.visible = false
		mouse_filter = Control.MOUSE_FILTER_IGNORE


func _on_exit_pressed() -> void:
	$Panel.visible = false
	mouse_filter = Control.MOUSE_FILTER_IGNORE
