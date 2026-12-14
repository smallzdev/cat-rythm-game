extends Button

@onready var finishPannel = %songCompletedPannel

func _on_home_button_pressed() -> void:
	finishPannel.visible = false
	get_tree().change_scene_to_file("res://scenes/menus/main_game.tscn")

func _on_replay_button_pressed() -> void:
	finishPannel.visible = false
	get_tree().reload_current_scene()

func _on_songedit_button_pressed() -> void:
	finishPannel.visible = false
	get_tree().change_scene_to_file("res://scenes/menus/song_settings.tscn")
