extends Area2D 

class_name DestroyZone


func _ready() -> void:
	connect("body_entered",kill)

func kill(_body : Node2D) -> void:
	_body.queue_free()
