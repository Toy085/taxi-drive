@tool
@icon("res://addons/at-icons/node3d/unwrap.svg")
extends Node
class_name MapGenerator

@export var world_size: Vector2i = Vector2i(64, 64)
@export var total_steps: int = 600
@export_tool_button("Generate Map") var map_gen_btn = generate_map


func _ready() -> void:
	generate_map()


func generate_map():
	pass
