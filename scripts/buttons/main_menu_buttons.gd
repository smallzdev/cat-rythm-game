extends Button

func _ready() -> void:
	%catSprite.frame = Global.catAppearance
	%catSprite.animation = Global.style

# main play button
func _on_playbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/loader.tscn")

func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/credits.tscn")

func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/settings.tscn")

func _on_songbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/song_settings.tscn")
