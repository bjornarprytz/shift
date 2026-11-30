class_name Suspect
extends Node2D

signal focus(sus: Suspect)
signal hover(sus: Suspect, on:bool)

@export var suspect_name: String = ["J", "S", "D", "G", "C", "L"].pick_random()
@export var walk_speed: float = 400.0
@export var profile: Profile = Profile.new()

@onready var body: Body = %Body
@onready var head: Head = %Head
@onready var suspect_state: StateMachine = %SuspectState

var name_tag_tween:Tween

var part: CanvasItem

var is_in_focus: bool

var target_pos: Vector2 = Vector2.INF
var bob_tween: Tween

func _ready() -> void:
	body.set_breath(1.0, 4.0, 2.0, 2.0)

func apply_appearance(appearance: Appearance):
	profile.appearance = appearance
	head.apply_appearance(profile.appearance)
	body.apply_appearance(profile.appearance)
	position.y -= appearance.height_variation
	if (has_node("%NameTag")):
		%NameTag.hydrate(self)
	

func _process(delta: float) -> void:
	if (target_pos != Vector2.INF and target_pos != global_position):
		self.global_position = global_position.move_toward(target_pos, delta * walk_speed)
	elif bob_tween != null:
		_stop_bob()

func _stop_bob():
	await bob_tween.loop_finished
	bob_tween.kill()

func say(phrase: String):
	head.say(phrase)

func walk_to(target_global: Vector2, offset: float=-1.0):
	var bob_height := 10.0
	var walk_vector = target_global - global_position
	if (offset == -1.0):
		offset = randf_range(0.01, 0.2)
	
	if (walk_vector.length() == 0):
		return
	
	target_pos = self.global_position + walk_vector
	bob_tween = create_tween()
	bob_tween.tween_interval(offset)
	bob_tween.set_loops()
	bob_tween.tween_property(body, "position:y", -bob_height, 0.1).as_relative()
	bob_tween.tween_property(body, "position:y", bob_height, 0.1).as_relative()
	bob_tween.play()

func unnerve() -> void:
	suspect_state.push_state(RevealTellsState.new())
	
	return
	
	head.blink_timer.wait_time = 0.32
	head.squint()
	
	for t in profile.tells:
		var parts = t.get_body_parts(self)
		
		for p in parts:
			p.start_tell(t)

func renerve() -> void:
	suspect_state.pop_state()
	
	return
	
	head.blink_timer.wait_time = 1.0
	head.unsquint()
	
	for t in profile.tells:
		var parts = t.get_body_parts(self)
		
		for p in parts:
			p.stop_tell(t)

func _show_tag():
	var name_tag = %NameTag
	if (name_tag.visible == true && name_tag.scale.y > .27):
		return
	if (name_tag_tween != null):
		name_tag_tween.stop()
	
	name_tag.show()
	name_tag.scale.y = 0.0
	name_tag_tween = create_tween()
	name_tag_tween.tween_property(name_tag, "scale:y", .3, .3)

func _hide_tag():
	var name_tag = %NameTag
	if (name_tag_tween != null):
		name_tag_tween.stop()
	
	name_tag_tween = create_tween()
	name_tag_tween.tween_property(name_tag, "scale:y", 0.0, .3)
	name_tag_tween.tween_callback(name_tag.hide)
	

func _on_control_gui_input(event: InputEvent) -> void:
	if (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT  and event.is_pressed()):
		focus.emit(self)

func _on_control_mouse_entered() -> void:
	hover.emit(self, true)
	_show_tag()

func _on_control_mouse_exited() -> void:
	hover.emit(self, false)
	if (!is_in_focus):
		_hide_tag()
