extends Button

@onready var confirmPannel = %confirmPannel
@onready var gingerAppearanceB = $"../gingerAppearanceButton"
@onready var greyAppearanceB = $"../greyAppearanceButton"

func _ready() -> void:
	if Global.catAppearance == 0:
		gingerAppearanceB.disabled = true
		greyAppearanceB.disabled = false
	elif Global.catAppearance == 1:
		greyAppearanceB.disabled = true
		gingerAppearanceB.disabled = false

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
