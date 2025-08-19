extends GPUParticles2D 
class_name HyperFire
@export var hypr : HyperMeter 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hypr.connect("charge_ready",emit)
	hypr.connect("charge_used",disemit)
	emitting = false

func emit() -> void:
	emitting = true

func disemit() -> void:
	emitting = false 