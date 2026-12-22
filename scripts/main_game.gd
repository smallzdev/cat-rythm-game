extends Node2D
# I added a lot of comments to this script because it
# kinda confuses me when I need to fix bugs n stuff

# all the beat notes, this is kinda messy so I def need
# to make it easier to add more songs. THis will do for
# now obviously.
var notes = [
	[2, 7, 11, 12, 16, 25, 29, 32, 39, 43, 49, 70, 75, 82, 85, 94, 97, 105, 115, 117, 125, 126, 127, 131, 141, 151],
	[3, 8, 10, 12, 22, 23, 28, 30, 35, 37, 43, 47, 60, 66, 72, 75, 77, 86, 94, 99, 108, 114, 119, 127, 134, 140, 149],
	[4, 9, 11, 15, 17, 21, 24, 27, 29, 33, 42, 52, 68, 73, 78, 87, 89, 92, 101, 102, 113, 123, 127, 135, 144, 147, 148, 149, 150, 151, 152],
	[5, 10, 13, 16, 20, 22, 36, 42, 45, 46, 64, 72, 80, 81, 82, 88, 92, 103, 110, 112, 121, 123, 127, 137, 138, 146, 148, 149, 150, 151, 152]
]

var finishPannelShown = false

# to keep track of how many biscuits are earnt each round
var biscuitsEarntInRound = null

# the art drawing thing that basically makes the lanes
# and beats :D
func _draw() -> void:
		
	for i in 5:
		var start = Vector2(100 * i + 200, 0)
		var end = Vector2(100 * i + 200, 720)
		draw_line(start, end, Color.BLACK, 3)
		if i < 4:
			var label_pos = Vector2(100 * (i+0.5) + 200, 620 + 30)
			draw_string(ThemeDB.fallback_font, label_pos, str(i+1), HORIZONTAL_ALIGNMENT_CENTER)
			var judge_start = Vector2(200, 620)
			var judge_end = Vector2(100 * 4 + 200, 620)
			draw_line(judge_start, judge_end, Color.BLACK, 3)
	for i in 4:
		for note in notes[i]:
			var y = null
			if Global.songID == 1:
				y = 620 + 100 * ($conductorBitBeat.beat - note)
			if Global.songID == 2:
				y = 620 + 100 * ($conductorMountainKing.beat - note)
			if y < -10:
				break
			var start = Vector2(100 * i + 200, y)
			var end = Vector2(100 * (i+1) + 200, y)
			draw_line(start, end, Color.BLACK, 5)

func _ready() -> void:
	var progressBar = %ProgressBar
	for i in range(98):
		await get_tree().create_timer(0.01).timeout
		progressBar.value += 1
	await get_tree().create_timer(0.1).timeout
	# cat appearance
	var catSprite = %catSprite
	catSprite.animation = "idle " + Global.style
	if Global.style == "sketch":
		catSprite.scale = Vector2(0.25, 0.25)
	else:
		catSprite.scale = Vector2(12, 12)
	catSprite.frame = Global.catAppearance
	progressBar.value += 1
	
	# HS Label
	if Global.songID == 1:
		%HSLabel.text = str(Global.highScore1)
	# custom notes for song 2
	elif Global.songID == 2:
		%HSLabel.text = str(Global.highScore2)
		notes = [
			[13, 33, 41, 50, 55, 57, 58, 59, 65, 71, 75, 81, 82, 86, 91, 94, 95, 96, 102, 112, 113, 114, 116, 117, 124, 126, 132, 134, 140, 141, 148, 149, 150, 152, 154, 165, 166, 167, 168, 173, 174, 176, 177, 179, 185, 193, 194, 195, 198, 203, 204, 205, 215, 216, 220, 222, 224, 225, 231, 233, 235, 238, 239, 242, 245, 255, 261, 264, 267, 273, 279, 281, 284, 285, 286, 303],
			[3, 6, 9, 14, 18, 23, 26, 29, 34, 38, 42, 49, 54, 60, 62, 72, 76, 81, 82, 84, 86, 104, 123, 127, 137, 138, 139, 140, 141, 142, 147, 151, 152, 153, 155, 160, 161, 162, 163, 164, 170, 172, 178, 180, 181, 185, 189, 190, 195, 197, 202, 209, 210, 211, 213, 219, 221, 227, 228, 230, 235, 242, 245, 254, 256, 261, 264, 268, 272, 279, 281, 284, 285, 286, 302],
			[4, 7, 10, 16, 20, 24, 27, 30, 36, 43, 48, 53, 61, 63, 68, 78, 85, 90, 93, 98, 114, 115, 116, 118, 119, 122, 128, 129, 130, 142, 144, 146, 150, 153, 156, 159, 161, 162, 163, 164, 169, 176, 177, 182, 186, 187, 192, 193, 198, 199, 200, 201, 208, 211, 214, 217, 218, 221, 223, 225, 226, 232, 233, 236, 242, 248, 253, 257, 261, 269, 271, 276, 281, 284, 287, 288, 303],
			[11, 12, 17, 31, 32, 44, 47, 52, 67, 69, 74, 79, 85, 88, 99, 100, 112, 113, 120, 121, 124, 131, 133, 135, 137, 138, 139, 145, 151, 154, 155, 156, 158, 159, 160, 165, 166, 167, 172, 173, 174, 178, 179, 183, 184, 186, 191, 194, 197, 205, 206, 211, 212, 218, 219, 220, 227, 228, 229, 232, 237, 242, 248, 252, 258, 261, 270, 276, 281, 284, 287, 288, 303]
		]
	await on_loaded()
	progressBar.value += 1
	await get_tree().create_timer(0.1).timeout
	%loadingPannel.visible = false
	
func on_loaded():
	if Global.songID == 1:
		await get_tree().process_frame
		$conductorBitBeat.play()
		
	# custom notes for song 2
	elif Global.songID == 2:
		await get_tree().process_frame
		$conductorMountainKing.play()

# score variable
var score = 0

# stat label for both high score and score displays
@onready var statLabel = %statsLabel
# hit label to display how accurate you were.
@onready var hitLabel = %hitLabel

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var songfinished = false
	if Global.songID == 1 and not $conductorBitBeat.playing:
		songfinished = true
	elif Global.songID == 2 and not $conductorMountainKing.playing:
		songfinished = true
	# finishing scree

	if songfinished and notes[1].is_empty() and notes[2].is_empty() and notes[3].is_empty() and notes[0].is_empty() and finishPannelShown == false:
		finishPannelShown = true
		%songCompletedPannel.visible = true
		%scoreLabel.text = "Score: " + str(score)
		if Global.songID == 1 and score > Global.highScore1:
			# if score is higher than hs, itwrites
			# current score to high score
			Global.highScore1 = score
		elif Global.songID == 2 and score > Global.highScore2:
			Global.highScore2 = score
		
		if Global.songID == 1:
			# song name finishing pannel
			%songNameLabel.text = "Song Name: Bit Beat"
			
			# grading system
			if score >= 250:
				%gradeText.text = "A"
				%gradeBackground.animation = "A"
				Global.biscuits += 10
				biscuitsEarntInRound = 10
			elif score < 250 and score > 195:
				%gradeText.text = "B"
				%gradeBackground.animation = "B"
				Global.biscuits += 7
				biscuitsEarntInRound = 7
			elif score < 195 and score > 120:
				%gradeText.text = "C"
				%gradeBackground.animation = "C"
				Global.biscuits += 5
				biscuitsEarntInRound = 5
			elif score < 120 and score > 70:
				%gradeText.text = "D"
				%gradeBackground.animation = "D"
				biscuitsEarntInRound = 0
			elif score < 70:
				%gradeText.text = "E"
				%gradeBackground.animation = "E"
				biscuitsEarntInRound = 0
				
		elif Global.songID == 2:
			# song name finishing pannel
			%songNameLabel.text = "Song Name: Mountain King"
			
			# grading system
			if score >= 350:
				%gradeText.text = "A"
				%gradeBackground.animation = "A"
				Global.biscuits += 15
				biscuitsEarntInRound = 15
			elif score < 350 and score > 250:
				%gradeText.text = "B"
				%gradeBackground.animation = "B"
				Global.biscuits += 10
				biscuitsEarntInRound = 10
			elif score < 250 and score > 180:
				%gradeText.text = "C"
				%gradeBackground.animation = "C"
				Global.biscuits += 7
				biscuitsEarntInRound = 7
			elif score < 180 and score > 100:
				%gradeText.text = "D"
				%gradeBackground.animation = "D"
				biscuitsEarntInRound = 0
			elif score < 100:
				%gradeText.text = "E"
				%gradeBackground.animation = "E"
				biscuitsEarntInRound = 0
		%HSLabel.text = "High Score: " + str(Global.highScore1)
		%biscuitsLabel.text = "+ Biscuits: " + str(biscuitsEarntInRound)
				
		if Global.songID == 2 and score > Global.highScore2:
			Global.highScore2 = score
			
	queue_redraw()
	
	for i in 4:
		var lane = notes[i]
		while not lane.is_empty():
			var note = lane[0]
			if Global.songID == 1:
				if note < $conductorBitBeat.beat - 0.5:
					lane.pop_front()
					hitLabel.text = "Miss :("
				else:
					break
			elif Global.songID == 2:
				if note < $conductorMountainKing.beat - 0.5:
					lane.pop_front()
					hitLabel.text = "Miss :("
				else:
					break
			else:
				# this is here for easy debug
				print("Error, Song ID invalid in main_game.gd script.")
				
	if Global.songID == 1:
		# updates both high score and score.
		statLabel.text = "Score: " + str(score) + "
		High Score: " + str(Global.highScore1)
	elif Global.songID == 2:
		statLabel.text = "Score: " + str(score) + "
		High Score: " + str(Global.highScore2)
			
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
	if Global.songID == 2:
		beatTimeCheckThing = abs($conductorMountainKing.beat - note)
	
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
	
# mobile controls
func _on_touch1_pressed() -> void:
	_handle_note_press(0)
	print(67)
func _on_touch_2_pressed() -> void:
	_handle_note_press(1)
func _on_touch3_pressed() -> void:
	_handle_note_press(2)
func _on_touch4_pressed() -> void:
	_handle_note_press(3)

@onready var pausePannel = %pausePannel

func _on_pause_button_pressed() -> void:
	if Global.songID == 1:
		$conductorBitBeat.stream_paused = true
	elif Global.songID == 2:
		$conductorMountainKing.stream_paused = true
	pausePannel.visible = true

func _on_play_button_pressed() -> void:
	if Global.songID == 1:
		$conductorBitBeat.stream_paused = false
	elif Global.songID == 2:
		$conductorMountainKing.stream_paused = false
	pausePannel.visible = false

func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()

func _on_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/main_menu.tscn")
