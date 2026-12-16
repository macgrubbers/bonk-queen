extends Button

@onready var root = $"../../.."
@onready var conductor = $"../../Conductor"
@onready var score_label = $"../Score"
@onready var combo_label = $"../Combo"
@onready var fever_meter = $"../FeverMeter"

var score := 0
var combo:int = 0
var last_hit_beat := -1

func _ready() -> void:
	pressed.connect(_on_pressed)

func _on_pressed():
	var spb = 60.0 / conductor.bpm
	var t = conductor.song_time() - conductor.first_beat
	var beat = roundi(t / spb)
	var error = abs(t - beat * spb)
	print("Error: ", error)

	if beat < 0 or beat == last_hit_beat:
		return  # no double scoring
	
	root.whack()

	if error <= 0.07:
		combo += 1
		score += 100
		last_hit_beat = beat
	elif error <= 0.15:
		combo += 1
		score += 50
		last_hit_beat = beat
	else:
		combo = 0
		score += 10
		last_hit_beat = beat
	
	fever_meter.add_fever(1, combo)
	
	score_label.text = "$" + str(score)
	combo_label.text = "x" + str(combo)
