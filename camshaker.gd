extends Camera2D
class_name CamShaker

@export var xcur : CurveTexture 
@export var ycur : CurveTexture
@export var amplifier : float
@export var speed : float

var time : float= 10

func _ready():
	
	print(xcur.curve.point_count)
	print(ycur.curve.point_count)


func shake() -> void:
	time = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time += delta*speed
	if time <= 1:
		position.x = xcur.curve.sample(time)*amplifier
		position.y = xcur.curve.sample(time)*amplifier
	else:
		position.x = 0 
		position.y = 0 
