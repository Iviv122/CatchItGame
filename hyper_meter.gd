extends ProgressBar 

class_name HyperMeter

@export var detect : Detector
@export var startValue : float

@export var timeCurve : Curve

@export var fuel : float = 0
var time : float = 10

signal charge_ready() 
signal charge_used() 

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("hyper"):
		if fuel >= startValue:
			start()
			emit_signal("charge_used")
		else:
			print("no fuel")

func _ready() -> void:
	detect.connect("captured",kills)

	max_value = startValue
	value = fuel

func start():
	fuel = 0
	time = 0
	value = 0

func _process(delta):
	time += delta
	if Engine.time_scale == 0:
		return
	Engine.time_scale = timeCurve.sample(time)

func kills(amount : int) -> void:
	if amount == 1:
		fuel += 3
	elif amount == 2:
		fuel += 8
	else:
		fuel += amount*5

	if fuel >= 100:
		emit_signal("charge_ready")

	value = fuel

