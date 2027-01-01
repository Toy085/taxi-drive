extends VehicleBody3D

@export var max_steer: float = 0.5
@export var speed: float = 100


func _process(delta: float) -> void:
	steering = move_toward(
		steering,
		Input.get_axis("steer_right", "steer_left") * max_steer,
		delta * 10,
	)

	engine_force = speed * Input.get_axis("brake", "accelerate")
