extends Label

func _process(_delta: float) -> void:
	text = "Money: " + str(Globals.money)
