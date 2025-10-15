extends CanvasLayer

@onready var clickSound: AudioStreamPlayer = $ClickSound
@onready var hoverSound: AudioStreamPlayer = $HoverSound

func _ready():
	var buttons = [
		$VBoxContainer/ResumeContainer/Resume,
		$VBoxContainer/RestartContainer/Restart,
		$VBoxContainer/ExitContainer/Exit
	]

	for button in buttons:
		button.pivot_offset = button.size / 2
		button.pressed.connect(_on_button_pressed.bind(button))
		button.mouse_entered.connect(_on_button_hover_enter.bind(button))
		button.mouse_exited.connect(_on_button_hover_exit.bind(button))

func _physics_process(_delta):
	if Input.is_action_just_pressed("Pause_Key"):
		get_tree().paused = not get_tree().paused
		visible = not visible

func _on_button_pressed(button: Button):
	clickSound.play()

	match button.name:
		"Resume":
			get_tree().paused = false
			visible = false

		"Restart":
			get_tree().paused = false
			get_tree().reload_current_scene()

		"Exit":
			get_tree().paused = false
			get_tree().change_scene_to_file("res://scenes/Screens/MainMenuScreen.tscn")

func _on_button_hover_enter(button: Button):
	hoverSound.play()
	_animate_scale(button, Vector2(1.1, 1.1))

func _on_button_hover_exit(button: Button):
	_animate_scale(button, Vector2(1, 1))

func _animate_scale(button: Button, target_scale: Vector2):
	var tween = create_tween()
	tween.tween_property(button, "scale", target_scale, 0.15).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
