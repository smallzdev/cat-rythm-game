extends HSlider

@onready var volumeLabel = %volumeLabel
@onready var volumeSlider = %volumeSlider

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var getVolume = AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Master"))
	volumeLabel.text = "Volume: " + str(round(getVolume))
	volumeSlider.value = round(getVolume)

func _on_volume_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), linear_to_db(value))
	var getVolume = AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Master"))
	volumeLabel.text = "Volume: " + str(round(getVolume))
