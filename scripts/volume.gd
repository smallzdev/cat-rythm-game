extends HSlider

@onready var volumeLabel = %volumeLabel
@onready var volumeSlider = %volumeSlider

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var getVolume = AudioServer.get_bus_volume_linear(AudioServer.get_bus_index("Master"))
# explaining the following code. So basically, it changes
# the volume label to Volume: + str(int(round(getVolume * 100)))
# The str() is to string it, int() to drop the .0, and
# it multiplies it by 100 to convert into a percentage.
	volumeLabel.text = "Volume: " + str(int(round(getVolume * 100))) + "%"
	volumeSlider.value = getVolume

func _on_volume_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"), value)
	var getVolume = AudioServer.get_bus_volume_linear(AudioServer.get_bus_index("Master"))
	volumeLabel.text = "Volume: " + str(int(round(getVolume * 100))) + "%"
