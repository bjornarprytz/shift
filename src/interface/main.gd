extends Node2D

@onready var camera: Camera2D = %Camera

@onready var suspect_factory = preload("res://interface/suspect.tscn")
@onready var spotlight: PointLight2D = %Spotlight

@export var suspect_count: int = 7
@export var character_variations: AppearanceVariations
@export var tells_variations: TellVariations

@onready var suspects: Node2D = %Suspects
@onready var lineup_pos: Node2D = $LineupPos
@onready var detective: Suspect = %DetectiveReflection
@onready var detective_back: SuspectBack = %DetectiveBack

@onready var detective_target_pos: Node2D = %Detective_target_pos
@onready var detective_back_target_pos: Node2D = %DetectiveBack_target_pos

@onready var focus_ui: FocusUI = %FocusUI
@onready var victory_ui: PanelContainer = %Victory
@onready var victory_label: RichTextLabel = %Label
@onready var explanation_label: RichTextLabel = %Explanation

var focus_tween: Tween

var guilty: Suspect
var current_focus: Suspect

func _on_focus_changed(s: Suspect):
	if (current_focus != null):
		current_focus.is_in_focus = false
	current_focus = s
	if (current_focus != null):
		current_focus.is_in_focus = true
	if (focus_tween != null):
		focus_tween.stop()
	
	focus_ui.hydrate(s, guilty)
	
	var target_pos = (s.head.global_position + (Vector2.DOWN * 40.0)) if s != null else Vector2(640.0, 360.0)
	var target_zoom = Vector2.ONE * 3 if s != null else Vector2.ONE
	var target_detective_alpha = 0.0 if s != null else .4
	var target_ui_alpha = 1.0 if s != null else .0
	var callback = detective.hide if s != null else detective.show
	
	focus_tween = create_tween().set_parallel().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CIRC)
	focus_tween.tween_property(camera, "global_position", target_pos, .5)
	focus_tween.tween_property(camera, "zoom", target_zoom, .5)
	focus_tween.tween_property(detective, "modulate:a", target_detective_alpha, .1)
	focus_tween.tween_property(focus_ui, "modulate:a", target_ui_alpha, .1)
	focus_tween.tween_callback(callback)

func _process(delta: float) -> void:
	spotlight.global_position = get_global_mouse_position()

func _load_suspects() -> Array[Suspect]:
	var s: Array[Suspect] = []
	var i = 0
	for c in range(suspect_count):
		var new_sus = suspect_factory.instantiate() as Suspect
		suspects.add_child(new_sus)
		new_sus.position = (Vector2.LEFT * 700) + (Vector2.LEFT * 150.0 * i) + (Vector2.DOWN * 500.0)
		new_sus.apply_appearance(character_variations.create_random_appearance())
		new_sus.profile.tells = tells_variations.create_random(3, 5)
		new_sus.focus.connect(_on_focus_changed)
		s.push_back(new_sus)
		i += 1
	
	guilty = detective
	
	return s

func _get_suspects() -> Array[Suspect]:
	var s: Array[Suspect] = []
	for c in suspects.get_children():
		assert (c is Suspect)
		s.push_back(c)
	return s

func _get_lineup_pos() -> Array[Node2D]:
	var p: Array[Node2D] = []
	
	for c in lineup_pos.get_children():
		p.push_back(c)
	return p

func _ready() -> void:
	_load_suspects()
	Events.game_over.connect(_on_game_over)

func _on_game_over(match_percent: float, matched: Array[Tell]):
	victory_ui.show()
	
	explanation_label.text = "You matched: %d tells" % matched.size()
	victory_label.text = "[color=yellow]%.2f%%[/color] change of escaping justice!" % (match_percent * 100)

func _on_left_button_pressed() -> void:
	print("Pressed left button")

func _on_right_button_pressed() -> void:
	print("Pressed right button")

func _on_button_mouse_entered(source: Control) -> void:
	print("Hovering button %s" % [source])

func _on_line_edit_text_submitted(new_text: String) -> void:
	for c in _get_suspects():
		c.say(new_text)

func _on_character_creation_appearance_selected(appearance: Appearance) -> void:
	detective.apply_appearance(appearance)
	detective_back.apply_appearance(appearance)
	detective.profile.tells = tells_variations.create_random(5, 5)
	detective.suspect_state.push_state(RevealTellsState.new())
	_action_scene()

func _suspects_enter():
	var pos = _get_lineup_pos()
	var sus = _get_suspects()
	
	for s in sus:
		var p = pos.pop_front()
		s.walk_to(p.global_position)

func _action_scene():
	detective.walk_to(detective_target_pos.global_position,0.0)
	detective_back.walk_to(detective_back_target_pos.global_position)
	
	_suspects_enter()

func _on_focus_ui_cancel() -> void:
	_on_focus_changed(null)


func _on_focus_ui_gui_input(event: InputEvent) -> void:
	if (event.is_action_pressed("ui_cancel")):
		print("Cancel")
		_on_focus_changed(null)


func _on_focus_ui_convict(sus: Suspect) -> void:
	Events.game_over.emit(guilty.profile.tells_match(sus.profile), guilty.profile.tells_match_list(sus.profile))

var detective_tween: Tween

func _on_detective_hover_mouse_entered() -> void:
	detective_tween = create_tween()
	detective_tween.tween_property(detective, "modulate:a", 1.0, .4)
	print("entered")


func _on_detective_hover_mouse_exited() -> void:
	detective_tween = create_tween()
	detective_tween.tween_property(detective, "modulate:a", .4, .4)
	print("exited")


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://interface/main.tscn")
