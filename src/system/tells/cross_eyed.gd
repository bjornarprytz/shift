class_name CrossEyedTell
extends Tell

var tweens: Array[Tween] = []

func get_part() -> Tell.Part:
	return Tell.Part.EXPRESSION

func reveal(sus: Suspect):
	var t = sus.head.eyes.create_tween().set_parallel()
	t.tween_property(sus.head.eye_l, "focal_point:x", 200.0, 0.5).as_relative()
	t.tween_property(sus.head.eye_r, "focal_point:x", -200.0, 0.5).as_relative()
	tweens.append(t)
	sus.say("O")

func conceal(sus: Suspect):
	for tween in tweens:
		tween.kill()
	tweens.clear()

func describe() -> String:
	return "Cross-eyed"
