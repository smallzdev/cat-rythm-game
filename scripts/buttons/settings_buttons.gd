extends Button

@onready var confirmPannel = %confirmPannel

# buttons
@onready var gingerAppearanceB = $"../gingerAppearanceButton"
@onready var greyAppearanceB = $"../greyAppearanceButton"
@onready var pixelStyleB = %pixelStyleButton
@onready var sketchStyleB = $"../sketchStyleButton"


func _ready() -> void:
	%biscuitsLabel.text = "Biscuits: " + str(Global.biscuits)
	if Global.catAppearance == 0:
		gingerAppearanceB.disabled = true
		greyAppearanceB.disabled = false
	elif Global.catAppearance == 1:
		greyAppearanceB.disabled = true
		gingerAppearanceB.disabled = false
		
	if Global.style == "pixel":
		pixelStyleB.disabled = true
		sketchStyleB.disabled = false
	elif Global.style == "sketch":
		sketchStyleB.disabled = true
		pixelStyleB.disabled = false

func _on_resetbutton_pressed() -> void:
	confirmPannel.visible = true

func _on_songsettings_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/song_settings.tscn")

func _on_ginger_appearance_button_pressed() -> void:
	Global.catAppearance = 0
	self.disabled = true
	greyAppearanceB.disabled = false

func _on_grey_appearance_button_pressed() -> void:
	Global.catAppearance = 1
	self.disabled = true
	gingerAppearanceB.disabled = false

func _on_pixel_style_button_pressed() -> void:
	Global.style = "pixel"
	self.disabled = true
	sketchStyleB.disabled = false
