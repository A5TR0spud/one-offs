@tool
class_name BallBase
extends RigidBody2D

@export var TOP_SPEED: float = 120
@export var BOTTOM_SPEED: float = 120
@export var RADIUS: float = 10.5:
	get:
		return RADIUS
	set(value):
		if is_node_ready():
			Collider.shape.radius = value
		RADIUS = value

const HORIZONTAL_BOUND: int = 640
const VERTICAL_BOUND: int = 360
@onready var Collider = $CollisionShape2D

func _ready():
	Collider.shape.radius = RADIUS

func _physics_process(delta):
	if Engine.is_editor_hint():
		return
	if linear_velocity.length_squared() > TOP_SPEED * TOP_SPEED:
		linear_velocity = linear_velocity.normalized() * TOP_SPEED
	if linear_velocity.length_squared() < BOTTOM_SPEED * BOTTOM_SPEED:
		if linear_velocity == Vector2.ZERO:
			linear_velocity = Vector2.ONE
		linear_velocity = linear_velocity.normalized() * BOTTOM_SPEED
	if global_position.x < -HORIZONTAL_BOUND + RADIUS:
		global_position.x = -HORIZONTAL_BOUND + RADIUS
		linear_velocity.x = abs(linear_velocity.x)
	if global_position.x > HORIZONTAL_BOUND - RADIUS:
		global_position.x = HORIZONTAL_BOUND - RADIUS
		linear_velocity.x = -abs(linear_velocity.x)
	if global_position.y < -VERTICAL_BOUND + RADIUS:
		global_position.y = -VERTICAL_BOUND + RADIUS
		linear_velocity.y = abs(linear_velocity.x)
	if global_position.y > VERTICAL_BOUND - RADIUS:
		global_position.y = VERTICAL_BOUND - RADIUS
		linear_velocity.y = -abs(linear_velocity.x)
