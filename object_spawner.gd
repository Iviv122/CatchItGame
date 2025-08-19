extends Node2D
class_name ObjectSpawner

@export var size: Shape2D
@export var point1: Vector2 
@export var point2: Vector2 

@export var things: Array[PackedScene]

@export var forceMin: float
@export var forceMax: float

@export var starter : Thing

@export var audio_manager : AudioManager

var spawning = false

# how often we spawn
@export var startTime = 2.3
@export var endTime = 0.4
var currentTime = 0
var currentReloadTime = 0

# how fast we progres
@export var progressSpeed = 1.5 

func _ready() -> void:
	starter.connect("ondie",start)

func _process(delta: float) -> void:
	if spawning:
		if 0 >= currentTime:
			spawn()
			currentTime = currentReloadTime
			if currentReloadTime > endTime:
				currentReloadTime -= 0.1*progressSpeed
		else:
			currentTime -= delta

func start() -> void:
	spawning = true
	currentTime = startTime
	currentReloadTime = startTime

func spawn() -> void:
	audio_manager.throw_sound.play()	

	var width = size.get_rect().size.x / 2
	var height = size.get_rect().size.y / 2

	var i = things.pick_random()
	var a = i.instantiate()
	

	if randi_range(0,3) == 3:
		if randi_range(0,1) == 1:
			a.position = point1 + global_position
			a.apply_central_impulse(Vector2(1,-3).normalized() * forceMax)
		else:
			a.position = point2 + global_position
			a.apply_central_impulse(Vector2(-1,-3).normalized() * forceMax)
	else:
		a.position = Vector2(randf_range(-width, width), randf_range(-height, height)) + global_position
		a.apply_central_impulse(Vector2.UP * randf_range(forceMin, forceMax))

	get_parent().add_child(a)
