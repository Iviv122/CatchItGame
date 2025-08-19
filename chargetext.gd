extends Label 
class_name  ChargeText
@export var meter : HyperMeter
@export var speed : float

@export var H : float
var time = 0

func _ready() -> void:
	meter.connect("charge_ready",ready)
	meter.connect("charge_used",hide)
	hide()
func ready() -> void:
	show()


func _process(delta: float) -> void:
	label_settings.font_color = Color.from_hsv(H,0.75-cos(time)*0.25,1)
	time += delta*speed 
