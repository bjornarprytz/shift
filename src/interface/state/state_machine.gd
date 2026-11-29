class_name StateMachine
extends Node2D

@export var sus: Suspect

@export var idle_state: SuspectState = Idle.new()

@onready var _current_state : SuspectState = idle_state

func push_state(new: SuspectState):
	if _current_state != null:
		_current_state.end(sus)
	new.start(sus)
	_current_state = new

func pop_state():
	_current_state = idle_state

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (_current_state != null):
		_current_state.proc(sus, delta)
