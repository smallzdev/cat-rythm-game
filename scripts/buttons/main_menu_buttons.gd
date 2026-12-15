extends Button

func _ready() -> void:
	%catSprite.frame = Global.catAppearance

# main play button
func _on_playbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/main_game.tscn")

func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/credits.tscn")

func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/settings.tscn")

func _on_songbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/song_settings.tscn")
