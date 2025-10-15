extends CharacterBody2D

const SPEED = 450.0
const JUMP_VELOCITY = -725.0
const GRAVITY_MULTIPLIER = 2.2

@onready var animatedSprite = $AnimatedSprite2D
@onready var soundJump = $JumpSound
@onready var dropSound = $DropSound

var direction = 0
var isLookingRight = true
var leap = false
var foodCollected = 0
var onPad = false

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * GRAVITY_MULTIPLIER * delta
	else:
		if leap:
			leap = false
			dropSound.play()

	if Input.is_action_pressed("Jump_Key") and is_on_floor() and not onPad:
		leap = true
		soundJump.play()
		velocity.y = JUMP_VELOCITY

	if Input.is_action_pressed("Left_Key"):
		direction = -1
		if isLookingRight:
			scale.x = -scale.x
			isLookingRight = false
	elif Input.is_action_pressed("Right_Key"):
		direction = 1
		if not isLookingRight:
			scale.x = -scale.x
			isLookingRight = true
	else:
		direction = 0

	if direction != 0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	updateAnimations()

func updateAnimations():
	if not is_on_floor():
		if velocity.y < 0:
			animatedSprite.play("jump")
		else:
			animatedSprite.play("fall")
		return
	
	if velocity.x == 0:
		animatedSprite.play("idle")
	else:
		animatedSprite.play("run")
