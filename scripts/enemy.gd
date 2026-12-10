
extends CharacterBody2D

@export var speed: float = 50.0
@export var health: int = 100
@export var damage: int = 10
@export var attack_range: float = 55.0
@export var attack_cooldown: float = 1.0

var player: CharacterBody2D
var can_attack: bool = true

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var hit_sprite: Sprite2D = $HitSprite
@onready var health_bar: ProgressBar = $HealthBar


func _ready() -> void:
	add_to_group("enemies")

	# Configure health bar
	health_bar.max_value = health
	health_bar.value = health

	# Hide alternate sprite initially
	hit_sprite.visible = false

	print("Enemy script ready!")


func _physics_process(delta: float) -> void:

	# Find player
	if not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player") as CharacterBody2D

	# Apply gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Stop if player cannot be found
	if not is_instance_valid(player):
		velocity.x = 0
		move_and_slide()
		return

	# Calculate horizontal distance to player
	var horizontal_distance = player.global_position.x - global_position.x

	# Move toward player
	if abs(horizontal_distance) > attack_range:
		velocity.x = sign(horizontal_distance) * speed
	else:
		velocity.x = 0

		# Attack when close enough
		if can_attack:
			attack_player()

	# Face the player
	if horizontal_distance != 0:
		anim.flip_h = horizontal_distance < 0
		hit_sprite.flip_h = anim.flip_h

	# Apply movement
	move_and_slide()


func attack_player() -> void:
	if not is_instance_valid(player):
		return

	can_attack = false

	player.take_damage(damage)

	await get_tree().create_timer(attack_cooldown).timeout

	if is_inside_tree():
		can_attack = true


func take_damage(amount: int) -> void:
	health -= amount

	# Update health bar
	health_bar.value = health

	print("Enemy health: ", health)

	# Check for death
	if health <= 0:
		queue_free()
		return

	# Show alternate texture
	anim.visible = false
	hit_sprite.visible = true

	await get_tree().create_timer(0.15).timeout

	# Return to normal appearance
	if is_inside_tree():
		hit_sprite.visible = false
		anim.visible = true
