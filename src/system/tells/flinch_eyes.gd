class_name FlinchEyesTell
extends Tell

var tweens: Array[Tween] = []

func get_part() -> Tell.Part:
	return Tell.Part.EXPRESSION

func reveal(sus: Suspect):
	var x_min = Vector2(-300, 0)
	var x_max = Vector2(2000, 0)
	var y_min = Vector2(0, -300)
	var y_max = Vector2(0, 2000)
	
	var points: Array[Vector2] = []
	
	for p in range(randi_range(2, 5)):
		var v = [x_min, x_max, y_min, y_max].pick_random()
		
		var t = Vector2(v)
		if t.x == 0:
			t.x = randf_range(-300, 2000)
		else:
			t.y = randf_range(-300, 2000)
		
		points.push_back(Vector2(t))
	
	var eye_tween = sus.create_tween().set_loops()
	tweens.push_back(eye_tween)
	
	for p in points:
		eye_tween.tween_property(sus.head.eye_l, "focal_point", p, .1)
		eye_tween.set_parallel()
		eye_tween.tween_property(sus.head.eye_r, "focal_point", p, .1)
		eye_tween.set_parallel(false)
		eye_tween.tween_interval(randf_range(.69, 1.69))
	
	sus.say("y")

func conceal(sus: Suspect):
	for tween in tweens:
		tween.kill()
	tweens.clear()

    sus.say("f")

func describe() -> String:
	return "Flinching eyes"
