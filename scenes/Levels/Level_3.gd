extends Node2D

@export var counter: CanvasLayer

var next_scene_path := "res://scenes/Levels/Level_1.tscn"

func _ready() -> void:
	for node in get_tree().get_nodes_in_group("Food"):
		if node.has_signal("collected"):
			node.collected.connect(_on_food_collected)

func _on_food_collected() -> void:
	counter.add_collectible()

	if counter.count >= counter.max_collectibles:
		call_deferred("_change_scene")

func _change_scene() -> void:
	if ResourceLoader.exists(next_scene_path):
		get_tree().change_scene_to_file(next_scene_path)
