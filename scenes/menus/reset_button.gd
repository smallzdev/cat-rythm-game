extends Button

@onready var confirmPannel = %confirmPannel

func _on_resetbutton_pressed() -> void:
	confirmPannel.visible = true
