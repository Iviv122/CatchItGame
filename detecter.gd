extends Area2D

class_name Detector

@export var sounds : AudioManager

signal captured(count:int)

var bodies
func detect() -> void:

	sounds.pop_sound.play()

	var scene_tree = get_tree()
	await scene_tree.physics_frame
	await scene_tree.physics_frame

	bodies = get_overlapping_bodies()
	if bodies.size() > 0:
		emit_signal("captured",bodies.size())
	for i in bodies:
		i.die()
