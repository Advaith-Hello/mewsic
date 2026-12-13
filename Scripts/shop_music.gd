extends AudioStreamPlayer2D


func _ready() -> void:
	play(Globals.shop_music_position)


func _process(_delta: float) -> void:
	Globals.shop_music_position = get_playback_position()
