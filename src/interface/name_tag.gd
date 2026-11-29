class_name NameTag
extends PanelContainer


@onready var name_tag: RichTextLabel = %NameTag
@onready var location_tag: RichTextLabel = %LocationTag
@onready var height_tag: RichTextLabel = %HeightTag
@onready var id_tag: RichTextLabel = %IdTag

var letters = ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "Z", "X", "O", "T", "Y"]


func load(s: Suspect):
	name_tag.text = s.profile.appearance.last_name
	height_tag.text = str(int(s.profile.appearance.height_variation + 180.0))
	id_tag.text = str(randi_range(10000, 99999))
	location_tag.text = "%s%s%s" % [letters.pick_random(), letters.pick_random(), letters.pick_random()]
