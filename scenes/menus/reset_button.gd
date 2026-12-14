extends Button

@onready var confirmPannel = %confirmPannel

func _on_resetbutton_pressed() -> void:
	confirmPannel.visible = true

func _on_songsettings_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/song_settings.tscn")
