extends Node2D
# I added a lot of comments to this script because it
# kinda confuses me when I need to fix bugs n stuff

# all the beat notes, this is kinda messy so I def need
# to make it easier to add more songs. THis will do for
# now obviously.
var notes = [
	[2, 7, 11, 12, 16, 25, 29, 32, 39, 43, 49, 70, 75, 82, 85, 94, 97, 105, 115, 117, 125, 126, 127, 131, 141, 151, 155],
	[3, 8, 10, 12, 22, 23, 28, 30, 35, 37, 43, 47, 60, 66, 72, 75, 77, 86, 94, 99, 108, 114, 119, 127, 134, 140, 149],
	[4, 9, 11, 15, 17, 21, 24, 27, 29, 33, 42, 52, 68, 73, 78, 87, 89, 87, 92, 101, 102, 113, 123, 127, 135, 144, 147, 148, 149, 150, 151, 152],
	[5, 10, 13, 16, 20, 22, 36, 42, 45, 46, 64, 72, 80, 81, 82, 88, 92, 103, 110, 112, 121, 123, 127, 137, 138, 146, 148, 149, 150, 151, 152]
]

func _ready() -> void:
	# custom notes for song 2
	if Global.songID == 2:
		notes = [
			[3],
			[2],
			[4],
			[7]
		]

# score variable
var score = 0

# stat label for both high score and score displays
@onready var statLabel = %statsLabel
# hit label to display how accurate you were.
@onready var hitLabel = %hitLabel

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# finishing screen
	if notes[1].is_empty() and notes[2].is_empty() and notes[3].is_empty() and notes[0].is_empty():
		%songCompletedPannel.visible = true
		%scoreLabel.text = str(score)
		if score > Global.highScore:
			# if score is higher than hs, itwrites
			# current score to high score
			Global.highScore = score
		# grading system
		if score >= 250:
			%gradeText.text = "A"
			%gradeBackground.animation = "A"
		elif score < 250 and score > 195:
			%gradeText.text = "B"
			%gradeBackground.animation = "B"
		elif score < 195 and score > 120:
			%gradeText.text = "C"
			%gradeBackground.animation = "C"
		elif score < 120 and score > 70:
			%gradeText.text = "D"
			%gradeBackground.animation = "D"
		elif score < 70:
			%gradeText.text = "E"
			%gradeBackground.animation = "E"
			
		%HSLabel.text = str(Global.highScore)
	queue_redraw()
	
	for i in 4:
		var lane = notes[i]
		while not lane.is_empty():
			var note = lane[0]
			if note < $conductorBitBeat.beat - 0.5:
				lane.pop_front()
				hitLabel.text = "Miss :("
			else:
				break
	# updates both high score and score.
	statLabel.text = "Score: " + str(score) + "
	High Score: " + str(Global.highScore)

# the art drawing thing that basically makes the lanes
# and beats :D
func _draw() -> void:
		
	for i in 5:
		var start = Vector2(100 * i + 200, 0)
		var end = Vector2(100 * i + 200, 720)
		draw_line(start, end, Color.BLACK)
		if i < 4:
			var label_pos = Vector2(100 * (i+0.5) + 200, 620 + 30)
			draw_string(ThemeDB.fallback_font, label_pos, str(i+1), HORIZONTAL_ALIGNMENT_CENTER)
			var judge_start = Vector2(200, 620)
			var judge_end = Vector2(100 * 4 + 200, 620)
			draw_line(judge_start, judge_end, Color.BLACK)
	for i in 4:
		for note in notes[i]:
			var y = 620 + 100 * ($conductorBitBeat.beat - note)
			var start = Vector2(100 * i + 200, y)
			var end = Vector2(100 * (i+1) + 200, y)
			draw_line(start, end, Color.BLACK, 5)
			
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
# made this a variable cuz it was getting annoying typing
# everything
	var beatTimeCheckThing = abs($conductorBitBeat.beat - note)
	
	# basically, it adds points depending on how close to
	# the actual beattime you were. If that makes sense...
	if beatTimeCheckThing < 0.5 and beatTimeCheckThing > 0.25:
		lane_notes.pop_front()
		score += 1
		hitLabel.text = "Okay.."
	elif beatTimeCheckThing < 0.25 and beatTimeCheckThing > 0.1:
		lane_notes.pop_front()
		score += 2
		hitLabel.text = "Good"
	elif beatTimeCheckThing < 0.1:
		lane_notes.pop_front()
		score += 3
		hitLabel.text = "Perfect!"
	# subtracts score to prevent people spamming inputs
	else:
		score -= 2
		hitLabel.text = "Bad"
	
