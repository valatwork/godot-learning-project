@tool
class_name Hitbox
extends Area2D


@export var collision_shape: Shape2D:
	set(value):
		collision_shape = value
		if is_node_ready():
			apply_collision_shape()

@export_range(-180.0, 180.0, 1.0, "degrees") var shape_rotation: float = 0.0:
	set(value):
		shape_rotation = value
		if is_node_ready():
			apply_collision_shape()

@export var collision_enabled: bool:
	set(value):
		collision_enabled = value
		if is_node_ready():
			apply_collision_shape()

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	apply_collision_shape()

func apply_collision_shape() -> void:
	collision_shape_2d.shape = collision_shape
	collision_shape_2d.rotation_degrees = shape_rotation
	collision_shape_2d.set_deferred("disabled", not collision_enabled)
