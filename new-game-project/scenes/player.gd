extends CharacterBody2D


# --- Tweakable values ---
@export var move_speed: float = 200.0   # Horizontal speed
@export var jump_force: float = 350.0   # Jump strength
@export var gravity: float = 900.0      # Downward force
@export var wall_slide_speed: float = 40.0  # Slow sliding on walls
@export var max_health: int = 3         # Player health

# --- Runtime variables ---
var health: int
var velocity_y: float = 0.0

func _ready():
	health = max_health

func _physics_process(delta):
	var input_dir = Input.get_axis("ui_left", "ui_right")

	# Horizontal movement
	velocity.x = input_dir * move_speed

	# Gravity
	velocity.y += gravity * delta

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = -jump_force

	# Wall sliding
	if not is_on_floor():
		if $WallCheckLeft.is_colliding() or $WallCheckRight.is_colliding():
			if velocity.y > wall_slide_speed:
				velocity.y = wall_slide_speed
