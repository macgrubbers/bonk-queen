extends Node3D

var line:Array = []
@onready var line_front = $Start.global_position
var start_pos = Vector3(0,0,2)
var line_spacing:float = 1

var line_move_speed:float = 2

var peasant = preload("res://Peasant.tscn")

enum States{WAIT,MOVE}
var line_state:States = States.MOVE

func _ready() -> void:
	line.resize(10)
	for i in line.size():
		var new_peasant = peasant.instantiate()
		get_tree().current_scene.add_child(new_peasant)
		new_peasant.set_global_rotation(Vector3(0,PI,0))
		new_peasant.set_global_position(start_pos + Vector3(0,0,i*line_spacing))
		line[i] = new_peasant


func add_to_line():
	var line_back = line[-1].global_position
	var new_peasant = peasant.instantiate()
	get_tree().current_scene.add_child(new_peasant)
	new_peasant.set_global_rotation(Vector3(0,PI,0))
	new_peasant.set_global_position(line_back + Vector3(0,0,line_spacing))
	line.append(new_peasant)

func _physics_process(delta: float) -> void:
	if line_state == States.MOVE:
		move_line(delta)
	
	else:
		stop_line()
	

func move_line(delta:float):
	for i in line.size():
		var peasant = line[i]
		var new_pos = peasant.global_position.move_toward(line_front + Vector3(0,0,i*line_spacing), delta * line_move_speed)
		line[i].global_position = new_pos
		peasant.anim_player.play("Run")
	
	var line_leader_pos:Vector3 = line[0].get_global_position()
	if line_leader_pos == line_front:
		line_state = States.WAIT

func stop_line():
	for i in line.size():
		var peasant = line[i]
		peasant.anim_player.play("idle")


func whack():
	if line_state != States.WAIT:
		return
	line_state = States.MOVE
	var peasant = line.pop_front()
	peasant.skeleton.active = true
	peasant.skeleton.physical_bones_start_simulation()
	var random_dir = randf_range(50,100) * [1, -1].pick_random()
	peasant.skeleton_head.apply_impulse(Vector3(random_dir,30,0))
	add_to_line()
	
