extends Area2D

#example code
var tile_size : int = 16




#the following code is from a Godot 3.5.1 tutorial using just tilemaps and is just
#here as an example

#var dir = Vector2.ZERO
#var cell_size = 16
#
#@onready var world = $".."
#@onready var tilemaplayer = $"../FloorLayer"
#
#func _ready() -> void:
	#cell_size = tilemaplayer.cellsize
#
#func _input(event: InputEvent) -> void:
	#if event.is_action_pressed("Left"):
		#dir = Vector2.LEFT
		#var can_move = check_tile()
		#if can_move:
			#self.global_position.x -= cell_size.x
		#else:
			#print("YOUR ARE HITTING THE WALLDUMBFUCK")
			#
	#if event.is_action_pressed("Right"):
		#dir = Vector2.RIGHT
		#var can_move = check_tile()
		#if can_move:
			#self.global_position.x += cell_size.x
		#else:
			#print("YOUR ARE HITTING THE WALLDUMBFUCK")
			#
	#if event.is_action_pressed("Up"):
		#dir = Vector2.UP
		#var can_move = check_tile()
		#if can_move:
			#self.global_position.y -= cell_size.y
		#else:
			#print("YOUR ARE HITTING THE WALLDUMBFUCK")
			#
	#if event.is_action_pressed("Down"):
		#dir = Vector2.DOWN
		#var can_move = check_tile()
		#if can_move:
			#self.global_position.y += cell_size.y
		#else:
			#print("YOUR ARE HITTING THE WALLDUMBFUCK")
			#
#
#func check_tile():
	#var new_pos = self.global_position + (dir * cell_size)
	#var con_pos = convert_pos(new_pos)
	#var tile_id = tilemaplayer.check_tile_id(con_pos)
	#
	#var acceptable_tile = false
	#for tile in tilemaplayer.walkable_tile_id:
		#if tile_id == tile:
			#acceptable_tile = true
	#
	#if acceptable_tile:
		#return true
	#else:
		#return false
#
#func convert_pos(pos : Vector2):
	#var converted = pos - (cell_size * 0.5)
	#converted /= cell_size
	#return converted
