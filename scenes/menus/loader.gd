extends Node2D

@onready var progressBar = $ProgressBar
@onready var errorLabel = $errorLabel

var progress: Array[float] = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ResourceLoader.load_threaded_request("res://scenes/menus/main_game.tscn")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var progressstatus = ResourceLoader.load_threaded_get_status("res://scenes/menus/main_game.tscn", progress)
	
	match progressstatus:
		ResourceLoader.THREAD_LOAD_IN_PROGRESS:
			var percentage = progress[0] * 100
			progressBar.value = percentage
		ResourceLoader.THREAD_LOAD_LOADED:
			set_process(false)
			await get_tree().process_frame
			var scene = ResourceLoader.load_threaded_get("res://scenes/menus/main_game.tscn").instantiate()
			get_tree().root.add_child(scene)
			get_tree().current_scene = scene
			queue_free()
		ResourceLoader.THREAD_LOAD_FAILED:
			errorLabel.visible = true
