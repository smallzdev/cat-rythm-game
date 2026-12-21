extends Button

# song display label
@onready var songDisplay = %songLabel
@onready var biscuitsLabel = %biscuitsLabel

func _ready() -> void:
	songDisplayUpdate()
	%HS1Label.text = "High Score: " + str(Global.highScore1)
	%HS2Label.text = "High Score: " + str(Global.highScore2)

# Bit Beat - ID 1
func _on_bitbeat_pressed() -> void:
	Global.songID = 1
	songDisplayUpdate()

# Mountain King - ID 2
func _on_mountainking_pressed() -> void:
	Global.songID = 2
	songDisplayUpdate()

# updates the label displaying current song name
func songDisplayUpdate():
	# biscuits ammount label 
	biscuitsLabel.text = "Biscuits: " + str(Global.biscuits)
	# rest of song updating:
	print("Song updated")
	if Global.songID == 1:
		songDisplay.text = "Current Song: Bit Beat"
		%bitbeatButton.disabled = true
		%mountainButton.disabled = false
	elif Global.songID == 2:
		songDisplay.text = "Current Song: Mountain King"
		%bitbeatButton.disabled = false
		%mountainButton.disabled = true
	else:
		songDisplay.text = "Current Song: Error, song not found."
