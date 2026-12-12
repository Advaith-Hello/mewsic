extends Button

@export var id: int

func _ready() -> void:
	$Label.text = "$" + str(Globals.shopMoney[id])

func _on_pressed() -> void:
	if Globals.money >= Globals.shopMoney[id]:
		Globals.money -= Globals.shopMoney[id]
		Globals.shopMoney[id] *= 1.5
		$Label.text = "$" + str(Globals.shopMoney[id])
		
		if id == 1: Globals.move_speed *= 1.1
		
		print(Globals.move_speed)
