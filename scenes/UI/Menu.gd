extends Control

@onready var clickSound: AudioStreamPlayer = $ClickSound
@onready var hoverSound: AudioStreamPlayer = $HoverSound

func _ready():
	var button_containers = [
		$VBoxContainer/PlayContainer/Play,
		$VBoxContainer/SettingsContainer/Settings,
		$VBoxContainer/CreditsContainer/Credits,
		$VBoxContainer/ExitContainer/Exit
	]

	for button in button_containers:
		button.pivot_offset = button.size / 2
		button.pressed.connect(_on_button_pressed.bind(button))
		button.mouse_entered.connect(_on_button_hover_enter.bind(button))
		button.mouse_exited.connect(_on_button_hover_exit.bind(button))

func _on_button_pressed(button: Button):
	clickSound.play()

	match button.name:
		"Play":
			$".".visible = false
			$"../SelectLevel".visible = true
		"Settings":
			$".".visible = false
			$"../Settings".visible = true
		"Credits":
			$".".visible = false
			$"../Credits".visible = true
		"Exit":
			get_tree().quit()

func _on_button_hover_enter(button: Button):
	hoverSound.play()
	_animate_scale(button, Vector2(1.1, 1.1))

func _on_button_hover_exit(button: Button):
	_animate_scale(button, Vector2(1, 1))

func _animate_scale(button: Button, target_scale: Vector2):
	var tween = create_tween()
	tween.tween_property(button, "scale", target_scale, 0.15).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
