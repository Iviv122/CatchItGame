extends CanvasLayer
class_name Restarter
@export var health : Health 
@export var RestarterPrefab : PackedScene 

@export var xfset : float
@export var yfset : float
func _ready() -> void:
	health.connect("gameover",spawn)

func restart() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()

func spawn() -> void:
	Engine.time_scale = 0

	var a = RestarterPrefab.instantiate()
	a.connect("ondie",restart)
	a.position = Vector2(xfset,yfset)

	add_child(a)
