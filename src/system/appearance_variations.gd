class_name AppearanceVariations
extends Resource

@export var eyebrows: Array[Texture2D] = []
@export var hair_styles_front: Array[Texture2D] = []
@export var hair_styles_back: Array[Texture2D] = []
@export var ears: Array[Texture2D] = []
@export var noses: Array[Texture2D] = []

@export var skin_colors: Array[Color] = []
@export var eye_colors: Array[Color] = []
@export var hair_colors: Array[Color] = []
@export var cheek_darkness_lower_bound: float = .5

var names: Array[String] = [
	"Blackwood", "Graves", "Vexley", "Crowe", "Nightshade", "Slyther", "Devious", "Cross", "Shadow", "Grimshaw", "Thorn", "Bloodworth", "Holloway", "Slick", "Venom", "Darkmore", "Sinister", "Voss", "Knives", "Lockwood", "Malice", "Rook", "Ashford", "Wicked", "Coldwell", "Blackthorn", "Sterling", "Harlow", "Decker", "Morrow", "Foxworth", "Crook", "Slade", "Nightingale", "Sable", "Gravesend", "Vandal", "Razor", "Grimwood", "Wraith"
]

func create_random_appearance() -> Appearance:
	var a = Appearance.new()
	a.eyebrows = eyebrows.pick_random()
	a.ear = ears.pick_random()
	var hairIndex = randi_range(0, hair_styles_front.size()-1)
	a.hair_style_front = hair_styles_front[hairIndex]
	a.hair_style_back = hair_styles_back[hairIndex]
	a.nose = noses.pick_random()
	a.height_variation = randf_range(-10.0, 10.0)
	
	
	a.hair_color = hair_colors.pick_random()
	a.eye_color = eye_colors.pick_random()
	a.skin_color = skin_colors.pick_random()
	a.eye_slit_gap_l = randf_range(2.0, 10.0)
	a.eye_slit_gap_r = randf_range(2.0, 10.0)
	
	a.brow_angle = randf_range(-15.0, 15.0)
	a.brow_height = randf_range(15.0, 30.0)
	a.cheek_darkness = randf_range(cheek_darkness_lower_bound, 1.0)
	
	a.last_name = names.pick_random()
	
	return a
	
