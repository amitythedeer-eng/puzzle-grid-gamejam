extends Area2D

#Plan is to use Vector2i to get my coordinates in the grid and localize all movement to Vector2i
#Coordinates within the grid.
#Player will pickup keys or other objects by walking into them

#example code
var tile_size : int = 16
var inputs = {"Right": Vector2.RIGHT,
"Left": Vector2.LEFT,
"Up": Vector2.UP,
"Down": Vector2.DOWN}

@onready var ray = $RayCast2D

func _ready() -> void:
	position = position.snapped(Vector2.ONE * tile_size)
	position += Vector2.ONE * tile_size/2

func _unhandled_input(event):
	for dir in inputs.keys():
		if event.is_action_pressed(dir):
			move(dir)

func move(dir):
	ray.target_position = inputs[dir] * tile_size
	ray.force_raycast_update()
	if !ray.is_colliding():
		position += inputs[dir] * tile_size
