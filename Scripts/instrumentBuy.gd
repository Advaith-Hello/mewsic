extends Button

@export var id: int

func _on_pressed() -> void:
	if Globals.money >= 5000.0 * id:
		Globals.money -= 5000.0 * id
		Globals.instrument = id

func _process(_delta: float) -> void:
	$"../Label".text = "Money: " + str(Globals.money)
