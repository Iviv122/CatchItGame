extends Control 
class_name  Health

@export var zones : Array[DestroyZone]
@export var sprites : Array[Node2D]
@export var removeOnDeath: Array[Node]
@export var offsetPower : float
@export var speed : float

var amount : int

signal gameover()

var time : float

func _ready() -> void:
	amount = sprites.size()
	print("Health: ", amount)
	for i in zones:
		i.connect("body_entered",damage)

func damage(_node: Node2D) -> void:
	if amount == 0:
		return
	amount-=1

	sprites[amount].queue_free()
	if amount == 0:
		print("Game Over")
		for i in removeOnDeath:
			i.queue_free()
		
		emit_signal("gameover")
		return

func _process(delta):
	time += delta*speed
	offset_left += sin(time)*offsetPower
	offset_bottom += cos(time)*offsetPower
	rotation_degrees = sin(time)
