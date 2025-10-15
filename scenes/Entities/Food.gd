extends Area2D

signal collected

@onready var animatedSprite = $AnimatedSprite2D
@onready var collectSound = $AudioStreamPlayer2D
var is_collected = false

func _ready() -> void:
	add_to_group("Food")
	animatedSprite.play("idle")
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("Player") and not is_collected:
		is_collected = true
		visible = false
		collectSound.play()

		collected.emit()

		if collectSound.stream and is_inside_tree():
			await get_tree().create_timer(collectSound.stream.get_length()).timeout

		call_deferred("queue_free")
