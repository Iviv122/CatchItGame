extends Node2D

class_name Mouse

var points: Array[Vector2] = []
var startIndex = 0

var TOTAL_LENGTH = 1250.0
var TOTAL_LENGTH_EASY = 125000.0

const MAX_DELTA = 5.0
var distanceSinceLast = 0.0

@export var line: Line2D
@export var poly: CollisionPolygon2D
@export var area: Detector 

@export var progress: ProgressBar

@export var drawingMat : Texture2D
@export var doneMat : Texture2D

var drawing: bool
var init_pos: Vector2

func _ready() -> void:
	progress.min_value = 0
	progress.max_value = 1
	progress.value = 1


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton && event.button_index == MOUSE_BUTTON_LEFT:
		if event.is_pressed():
			drawing = true
			reset()

			line.texture = drawingMat	
			points.push_back(get_global_mouse_position())
		else:
			drawing = false
			reset()
	elif drawing && event is InputEventMouseMotion:
		distanceSinceLast += event.screen_relative.length()
		if distanceSinceLast > MAX_DELTA:
			distanceSinceLast = 0
			points.push_back(event.position)
			update_line(points)

func reset():
	points = []
	line.points = points
	startIndex = 0

func get_line_length():
	var l = 0
	for i in points.size() - 2:
		l += (points[i + 1] - points[i]).length()
	return l

func loop_finished():
	drawing = false

	var realloop = points.slice(startIndex)
	
	poly.polygon = realloop
	line.texture = doneMat 
	
	area.detect()


func check_line_intersection() -> bool:
	var size = points.size()
	if size < 10: return false
	var start2 = points[size - 2]
	var end2 = points[size - 1]

	for i in size - 3:
		if i < size / 2 && (end2 - points[i]).length() < MAX_DELTA:
			startIndex = i
			return true
		if Geometry2D.segment_intersects_segment(points[i], points[i + 1], start2, end2):
			startIndex = i
			return true
	return false

func update_line(npoints):
	line.points = npoints
	var linelength = get_line_length()

	progress.value = 1 - linelength / TOTAL_LENGTH

	if linelength > TOTAL_LENGTH: reset()
	if check_line_intersection(): loop_finished()
