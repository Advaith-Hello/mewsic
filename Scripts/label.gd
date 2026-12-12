extends Label

func _process(_delta: float) -> void:
	text = "Money: " + str(Globals.money) + "\n" + "Health: " + str(round(Globals.player_health))
