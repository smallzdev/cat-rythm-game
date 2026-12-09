extends Node2D

var notes = [
	[2, 7, 11, 12, 16, 25, 32, 39, 43, 49, 70, 75, 82, 85],
	[3, 8, 10, 12, 18, 22, 23, 35, 37, 43, 47, 60, 77, 66, 72],
	[4, 9, 11, 15, 17, 21, 24, 27, 29, 42, 52, 68, 73, 78, 87, 89],
	[5, 10, 13, 16, 20, 22, 36, 42, 45, 46, 64, 80, 81, 82, 92]
]

var score = 0

@onready var statLabel = %statsLabel

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	queue_redraw()
	
	for i in 4:
		var lane = notes[1]
		while not lane.is_empty():
			var note = lane[0]
			if note < $conductorBitBeat.beat - 0.5:
				lane.pop_front()
			else:
				break
				
	statLabel.text = "Score: " + str(score) + "
	High Score: " + str(Global.highScore)
	
func _draw() -> void:
	for i in 5:
		var start = Vector2(100 * i + 200, 0)
		var end = Vector2(100 * i + 200, 720)
		draw_line(start, end, Color.WHITE)
		if i < 4:
			var label_pos = Vector2(100 * (i+0.5) + 200, 620 + 30)
			draw_string(ThemeDB.fallback_font, label_pos, str(i+1), HORIZONTAL_ALIGNMENT_CENTER)
			var judge_start = Vector2(200, 620)
			var judge_end = Vector2(100 * 4 + 200, 620)
			draw_line(judge_start, judge_end, Color.WHITE)
	for i in 4:
		for note in notes[i]:
			var y = 620 + 100 * ($conductorBitBeat.beat - note)
			var start = Vector2(100 * i + 200, y)
			var end = Vector2(100 * (i+1) + 200, y)
			draw_line(start, end, Color.WHITE, 5)
			
func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("1"):
		_handle_note_press(0)
	elif event.is_action_pressed("2"):
		_handle_note_press(1)
	elif event.is_action_pressed("3"):
		_handle_note_press(2)
	elif event.is_action_pressed("4"):
		_handle_note_press(3)
		
func _handle_note_press(lane: int) -> void:
	var lane_notes = notes[lane]
	if lane_notes.is_empty():
		return
	
	var note = lane_notes[0]
	
	if abs($conductorBitBeat.beat - note) < 0.5:
		lane_notes.pop_front()
		score += 1
	
