extends CharacterBody2D

@export var SPEED = 500.0
@export var JUMP_VELOCITY = -500.0
@export var ACCELERATION : float = 15.0
@export var JUMPS = 1

enum state {idle, run, jumpup, jumpdown, hurt}

var anim_state = state.idle
var camera_frozen = false

@onready var animator = $AnimatedSprite2D
@onready var animation_player = $AnimationPlayer

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func update_state():
	if anim_state == state.hurt:
		return

	if is_on_floor():
		if velocity == Vector2.ZERO:
			anim_state = state.idle
		elif velocity.x != 0:
			anim_state = state.run
	else:
		if velocity.y < 0:
			print("jumping")
			anim_state = state.jumpup
		else:
			print("falling")
			anim_state = state.jumpdown

func _process(_delta):
	if not camera_frozen:
		var cam = $Camera2D
		if cam:
			cam.global_position = global_position

func _physics_process(delta):
	# Gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Jump
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Horizontal movement
	var direction := Input.get_axis("ui_left", "ui_right")
	print(direction)

	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, ACCELERATION)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Flip sprite based on direction
	if direction > 0:
		animator.flip_h = false #Change to "true" to make player flip
	elif direction < 0:
		animator.flip_h = false

	update_state()
	move_and_slide()
