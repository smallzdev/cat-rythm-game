extends Button

@onready var confirmPannel = %confirmPannel
@onready var volumeLabel = %volumeLabel

# just hides the confirm pannel when cancelled
func _on_canceldeletion_pressed() -> void:
	confirmPannel.visible = false

# Resets all global vars to 0.
# make sure to add global variables here as you go
func _on_confirmdelete_pressed() -> void:
	Global.highScore1 = 0
	Global.highScore2 = 0
	Global.catAppearance = 0
	confirmPannel.visible = false
	# audio reset back to normal, and updates visuals
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"), 0.1)
	var getVolume = AudioServer.get_bus_volume_linear(AudioServer.get_bus_index("Master"))
	volumeLabel.text = "Volume: " + str(int(round(getVolume * 100))) + "%"
