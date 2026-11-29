class_name NameTag
extends PanelContainer


@onready var name_tag: RichTextLabel = %NameTag
@onready var id_tag: RichTextLabel = %IdTag

var letters = [
	"1", "2", "3", "4", "5", "6", "7", "8", "9", "0",
	"A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "Z", "X", "O", "T", "Y"]


func hydrate(s: Suspect):
	name_tag.text = s.profile.appearance.last_name
	id_tag.text = "%s%s%s-%s%s%s%s-%s%s%s" % [
		letters.pick_random(), 
		letters.pick_random(), 
		letters.pick_random(),
		letters.pick_random(),
		letters.pick_random(),
		letters.pick_random(),
		letters.pick_random(),
		letters.pick_random(),
		letters.pick_random(),
		letters.pick_random()
		]
