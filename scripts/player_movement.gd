@icon("res://addons/at-icons/node3d/car.svg")
extends VehicleBody3D
class_name Player

@export var max_steer: float = 0.5
@export var steer_speed: float = 6
@export var speed: float = 100


func _process(delta: float) -> void:
	steering = move_toward(
		steering,
		Input.get_axis("steer_right", "steer_left") * max_steer,
		delta * steer_speed,
	)

	engine_force = speed * Input.get_axis("brake", "accelerate")
