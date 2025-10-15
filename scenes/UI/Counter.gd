extends CanvasLayer

@export var max_collectibles: int = 20
@onready var icon = $ColorRect/HBoxContainer/Apple
@onready var label = $ColorRect/HBoxContainer/Label

var count: int = 0

func _ready():
	update_counter()

func update_counter():
	if count < 10:
		label.text = str(count).pad_zeros(1) + " / " + str(max_collectibles)
	else:
		if count >= 10:
			label.text = str(count).pad_zeros(2) + " / " + str(max_collectibles)

func add_collectible():
	if count < max_collectibles:
		count += 1
	update_counter()
