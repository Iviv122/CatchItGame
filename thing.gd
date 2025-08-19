extends RigidBody2D
class_name Thing 

@export var particles : PackedScene

@export var MinAngSpeed : float = 0
@export var MaxAngSpeed : float = 0

signal ondie()

func _ready() -> void:
	angular_velocity = randf_range(MinAngSpeed,MaxAngSpeed)

func die() -> void:

	var part =particles.instantiate()
	part.position = global_position
	part.emitting = true

	emit_signal("ondie")

	get_parent().add_child(part)

	queue_free()
