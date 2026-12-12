extends Node

var instrument: int = 0

var instruments: Array[PackedScene] = [preload("uid://cmlr5xmnev6ed"), preload("uid://dppuw4xjdau53"), preload("uid://dppuw4xjdau53")]
# bullet, drums(AOE), guitar(Short AOE)

var player: CharacterBody2D
var player_pos: Vector2
var player_health: float = 100.0
var player_hearts: int = 5
var move_speed = 500.0
var money: int = 100
var cranked_to_11: float = 100.0
<<<<<<< HEAD

var shopMoney: Array = [10, 10, 10, 10]
||||||| parent of 95f1623 (Hearts)
=======
var regen: float = 2.0
>>>>>>> 95f1623 (Hearts)
