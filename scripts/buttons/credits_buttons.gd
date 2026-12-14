extends Button

func _on_github_button_pressed() -> void:
	OS.shell_open("https://github.com/smallzdev")

func _on_font_button_pressed() -> void:
	OS.shell_open("https://github.com/smallzdev/Squiggle-Script")

func _on_tutorial_button_pressed() -> void:
	OS.shell_open("https://smallz.dev")
