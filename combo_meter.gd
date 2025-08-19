extends Label 
class_name ComboMeter

@export var detect : Detector

@export var zones : Array[DestroyZone]
@export var offsetPower : float
var streak : int = -1

@export var comboShaker : Shaker
@export var cameraShaker : CamShaker  

var time : float
func _ready() -> void:
	label_settings.font_color = Color.WHITE
	detect.connect("captured",refresh)

	for i in zones:
		i.connect("body_entered",break_combo)
	hide()

func refresh(count : int) -> void:
	streak += count
	# light shake
	comboShaker.shake()
	if streak > 0:
		show()
	label_settings.font_color = Color.WHITE
	text = "x" + str(streak)

func break_combo(_body: Node2D) -> void:
	# heavy shake
	streak = 0
	label_settings.font_color = Color.RED
	text = "X" 
	cameraShaker.shake()
	pass

func _process(delta: float) -> void:
	time += delta
	offset_left += sin(time)*offsetPower
	offset_bottom += cos(time)*offsetPower
	rotation_degrees = sin(time)
