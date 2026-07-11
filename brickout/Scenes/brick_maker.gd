extends Node2D

@onready var BasicBrick = preload("res://Scenes/Instantiable/Bricks/brick_base.tscn")

func _ready():
	MakeBricks(30, 7)

func MakeBricks(width: int, height: int):
	for child in get_children():
		child.queue_free()
	for i in range(width):
		for j in range(height):
			var u: int = i * 39 - (width * 39) / 2 + 20
			var v: int = (j - height) * 39
			var newBrick: Node2D = BasicBrick.instantiate()
			newBrick.position = Vector2(u, v)
			add_child(newBrick)
