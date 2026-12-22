extends Button

@onready var confirmPannel = %confirmPannel
@onready var panelTitle = %panelTitle
@onready var panelDesc = %yapyapText
@onready var volumeLabel = %volumeLabel
@onready var biscuitsLabel = %biscuitsLabel

# just hides the confirm pannel when cancelled
func _on_canceldeletion_pressed() -> void:
	confirmPannel.visible = false

func _on_sketch_style_button_pressed() -> void:
	if Global.sketchOwned == false:
		Global.pressReason = "sketch"
		Global.price = 60
		buyStyle()
	else:
		Global.style = "sketch"
		self.disabled = true
		$"../pixelStyleButton".disabled = false
	
func buyStyle():
	if Global.pressReason == "sketch" and Global.sketchOwned == false:
		panelTitle.text = "Purchase Required"
		panelDesc.text = "A purchase in biscuits (free currency) is required to unlock the " + str(Global.pressReason) + " style. It will cost " + str(Global.price) + " biscuits. Click confirm to procceed, or cancel to cancel."
		confirmPannel.visible = true
		
# Resets all global vars to 0.
# make sure to add global variables here as you go
func _on_confirmdelete_pressed() -> void:
	if not Global.pressReason == "sketch":
		Global.highScore1 = 0
		Global.highScore2 = 0
		Global.catAppearance = 0
		confirmPannel.visible = false
		# audio reset back to normal, and updates visuals
		AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"), 0.1)
		var getVolume = AudioServer.get_bus_volume_linear(AudioServer.get_bus_index("Master"))
		volumeLabel.text = "Volume: " + str(int(round(getVolume * 100))) + "%"
	
	elif Global.pressReason == "sketch" and Global.biscuits >= 60:
		Global.biscuits -= 60
		updateBiscuitsLabel()
		Global.style = "sketch"
		Global.sketchOwned = true
		
		# Disables and enables button cosmetics as well as
		# hiding the confirm pannel
		%pixelStyleButton.disabled = false
		$".".disabled = true
		confirmPannel.visible = false
		
	elif Global.pressReason == "sketch" and not Global.biscuits >= 60:
		print("Error, not enough biscuits.")
		confirmPannel.visible = false
	Global.pressReason = null

# self explanitory, yea just updates the label for biscuits
func updateBiscuitsLabel():
	biscuitsLabel.text = "Biscuits: " + str(Global.biscuits)
