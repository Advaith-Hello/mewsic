extends ColorRect


func _process(_delta: float) -> void:
	var amount = Globals.cranked_to_11 / 100.0
	Globals.cranked_to_11 = max(Globals.cranked_to_11, 0.0)
	material.set_shader_parameter("amount", amount)
	# material.set_shader_parameter(
	# "color", Color.from_hsv(1.0, 0.0, hue, 1.0))
	if Globals.is_cranked_to_11: $Label.show()
	else: $Label.hide()
