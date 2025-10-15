extends Area2D

@export var jumpForce := -1300.0
@onready var jumpAnim = $AnimatedSprite2D
@onready var sound = $AudioStreamPlayer2D

func _ready():	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	jumpAnim.animation_finished.connect(_on_animation_finished)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("Player"):
		jumpAnim.play("jump")
		body.velocity.y = jumpForce
		body.onPad = true
		
		if sound:
			sound.play()

func _on_body_exited(body: Node) -> void:
	if body.is_in_group("Player"):
		body.onPad = false

func _on_animation_finished() -> void:
	if jumpAnim.animation == "jump":
		jumpAnim.play("idle")
