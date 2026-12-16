extends ProgressBar

var fever_active:bool = false
var fever_duration:float = 7.0
var combo_scale:float = 0.25
@onready var fever_button:Button = $FeverButton

func _ready() -> void:
	fever_button.visible = false
	fever_button.pressed.connect(activate_fever)


func _physics_process(delta: float) -> void:
	if fever_active:
		var drain_amount = (100.0/7.0 * delta)
		value -= drain_amount
		if value == min_value:
			fever_active = false


func add_fever(amount:int, combo:int):
	if fever_active:
		return # No building fever while active!

	value += amount + (1 + combo_scale * sqrt(combo - 1))
	
	if value == max_value:
		fever_button.visible = true


func activate_fever():
	if value != max_value:
		return
	
	fever_active = true
	fever_button.visible = false
