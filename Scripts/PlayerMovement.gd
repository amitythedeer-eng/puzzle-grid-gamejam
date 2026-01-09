extends Node2D

@onready var tile_map = $".."
var tileSetNumber = 0
var deathTile = Vector2i(8,7)

var last_move_time : float 

@export var move_rate : float = 0.3

#timer for tile destruction
@onready var destroy_timer : Timer = $"../2 second timer"

func _process(delta: float) -> void:
	#if Input.is_action_pressed("Up"):
		#move(Vector2.UP)
	#elif Input.is_action_pressed("Down"):
		#move(Vector2.DOWN)
	#elif Input.is_action_pressed("Left"):
		#move(Vector2.LEFT)
	#elif Input.is_action_pressed("Right"):
		#move(Vector2.RIGHT)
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
		
		#start 2 second timer
		
		
	
	
	
	
	if tile_data.get_custom_data("death") == true:
		print("GAME OVER")



func _on__second_timer_timeout() -> void:
	pass
