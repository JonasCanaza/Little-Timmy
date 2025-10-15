extends CanvasLayer

@onready var clickSound: AudioStreamPlayer = $ClickSound
@onready var hoverSound: AudioStreamPlayer = $HoverSound

func _ready() -> void:
	var buttons = [
		$Back,
		$HBoxContainer/ButtonLevel_1,
		$HBoxContainer/ButtonLevel_2,
		$HBoxContainer/ButtonLevel_3
	]

	for button in buttons:
		button.pivot_offset = button.size / 2
		button.pressed.connect(_on_button_pressed.bind(button))
		button.mouse_entered.connect(_on_button_hover_enter.bind(button))
		button.mouse_exited.connect(_on_button_hover_exit.bind(button))

func _on_button_pressed(button: Button) -> void:
	clickSound.play()

	match button.name:
		"Back":
			$".".visible = false
			$"../Menu".visible = true

		"ButtonLevel_1":
			_open_scene("res://scenes/Levels/Level_1.tscn")

		"ButtonLevel_2":
			_open_scene("res://scenes/Levels/Level_2.tscn")

		"ButtonLevel_3":
			_open_scene("res://scenes/Levels/Level_3.tscn")

func _open_scene(path: String) -> void:
	if ResourceLoader.exists(path):
		get_tree().change_scene_to_file(path)

func _on_button_hover_enter(button: Button) -> void:
	hoverSound.play()
	_animate_scale(button, Vector2(1.1, 1.1))

func _on_button_hover_exit(button: Button) -> void:
	_animate_scale(button, Vector2(1, 1))

func _animate_scale(button: Button, target_scale: Vector2) -> void:
	var tween = create_tween()
	tween.tween_property(button, "scale", target_scale, 0.15).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
