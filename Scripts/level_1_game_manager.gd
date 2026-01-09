extends Node2D

@onready var Tilemap: TileMapLayer = $tilemaplayer

var tileSetNumber = 0
var deathTile = Vector2i(8,7)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mousePosition = get_global_mouse_position()
		var tilePosition = Tilemap.local_to_map(mousePosition - Tilemap.global_position)
		
		if Input.is_action_just_pressed("leftClick"):
			Tilemap.set_cell(tilePosition, tileSetNumber,deathTile)
		elif Input.is_action_just_pressed("rightClick"):
			Tilemap.set_cell(tilePosition)
