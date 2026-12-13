extends Button

@export var id: int

func _ready() -> void:
	$Label.text = "$" + str(Globals.shopMoney[id])
	$"../Label".text = "Money: " + str(Globals.money)
	
	if id == 0:
		text = "Money: " + str(Globals.shopClick[id])
	if id == 1:
		text = "Speed: " + str(Globals.shopClick[id])
	if id == 2:
		text = "Regen: " + str(Globals.shopClick[id])
	if id == 3:
		text = "Magnet: " + str(Globals.shopClick[id])

func _on_pressed() -> void:
	$"../Label".text = "Money: " + str(Globals.money)
	if Globals.money >= Globals.shopMoney[id]:
		Globals.shopClick[id] += 1
		
		Globals.money -= Globals.shopMoney[id]
		Globals.shopMoney[id] = ceil(1.8 * Globals.shopMoney[id])
		$Label.text = "$" + str(Globals.shopMoney[id])
		
		if id == 0: 
			Globals.enemyMoney *= 1.5
			text = "Speed: " + str(Globals.shopClick[id])
		if id == 1: 
			Globals.move_speed *= 1.1
			text = "Speed: " + str(Globals.shopClick[id])
		if id == 2: 
			Globals.regen *= 2
			text = "Regen: " + str(Globals.shopClick[id])
		if id == 3:
			Globals.magnet_radius *= 1.1
			text = "Magnet: " + str(Globals.shopClick[id])
