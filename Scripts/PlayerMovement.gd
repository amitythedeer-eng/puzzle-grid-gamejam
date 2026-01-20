extends Node2D

@export var scene_to_load : PackedScene

@onready var tile_map = $".."
var tile_set = 0
var death_tile = Vector2i(8,7)

var last_move_time : float 

@export var move_rate : float = 0.1
@export var tile_timer : float = 2.0

var pending_tiles: Dictionary = {}

var has_key = false

func _process(delta: float) -> void:
	var now = Time.get_unix_time_from_system()
	var tile_array: Array[Vector2i] = []
	
	for tile_pos in pending_tiles:
		if now - pending_tiles[tile_pos] >= tile_timer:
			tile_map.set_cell(tile_pos, tile_set, death_tile)
			tile_array.append(tile_pos)
	
	for tile_pos in tile_array:
		pending_tiles.erase(tile_pos)
	pass

func _unhandled_input(event):
	
	
	
	if Time.get_unix_time_from_system() - last_move_time > move_rate:
		if event.is_action_pressed("Up"):
			move(Vector2.UP)
			last_move_time = Time.get_unix_time_from_system()
			
		elif event.is_action_pressed("Down"):
			move(Vector2.DOWN)
			last_move_time = Time.get_unix_time_from_system()
			
		elif event.is_action_pressed("Left"):
			move(Vector2.LEFT)
			last_move_time = Time.get_unix_time_from_system()
			
		elif event.is_action_pressed("Right"):
			move(Vector2.RIGHT)
			last_move_time = Time.get_unix_time_from_system()
			
	else:
		return

func move(direction: Vector2):
	#Get current tile Vector2i
	var current_tile: Vector2i = tile_map.local_to_map(global_position)
	#get target tile Vector2i
	var target_tile: Vector2i = Vector2i(
		current_tile.x + direction.x,
		current_tile.y + direction.y,
	)
	print(current_tile, target_tile)
	#get custom data layer from custom tile
	var tile_data = tile_map.get_cell_tile_data(target_tile)
	
	if tile_data == null:
		print("no tile at ", target_tile)
		return
	
	if tile_data.get_custom_data("walkable") == false:
		return
	elif tile_data.get_custom_data("walkable") == true:
		
		#move the player
		global_position = tile_map.map_to_local(target_tile)
	
	if tile_data.get_custom_data("death") == true:
		get_tree().reload_current_scene()
		print("GAME OVER")
	
	if tile_data.get_custom_data("next") == true:
		if has_key == true:
			get_tree().change_scene_to_packed(scene_to_load)
	
	if not pending_tiles.has(target_tile):
		pending_tiles[target_tile] = Time.get_unix_time_from_system()

func _swap_tile():
	pass


func _on_area_2d_area_entered(area: Area2D) -> void:
	has_key = true
	
	print("YOU HAVE A KEY")


func _on_area_2d_2_area_entered(area: Area2D) -> void:
	pass # Replace with function body.
