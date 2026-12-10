
extends CharacterBody2D

@onready var anim = $AnimatedSprite2D
@onready var attack_area = $AttackArea

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

signal died

var is_dead: bool = false
var is_invulnerable: bool = false
var max_health: int
var spawn_position: Vector2

@onready var body_collision: CollisionShape2D = $CollisionShape2D

@export var health: int = 100
@export var attack_damage: int = 50
@export var attack_duration: float = .9

var is_attacking: bool = false
var facing: int = 1


func _ready() -> void:
	add_to_group("player")
	
	max_health = health
	spawn_position = global_position


func _physics_process(delta: float) -> void:

	if is_dead:
		velocity = Vector2.ZERO
		return
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Horizontal movement
	var direction = Input.get_axis("walk_left", "walk_right")

	if direction !=0:
		velocity.x = direction * SPEED
		facing = int(sign(direction))
		anim.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Attack input (left mouse button)
	if Input.is_action_just_pressed("Swing") and not is_attacking:
		attack()

	move_and_slide()

	# Don't interrupt the attack animation
	if not is_attacking:
		update_animations(direction)


func attack() -> void:
	is_attacking = true

	# Play attack animation
	anim.play("Swing")

	# Position attack area in front of player
	attack_area.position.x = 35 * facing

	# Track enemies already hit during this swing
	var hit_enemies: Array[Node2D] = []

	# Keep checking for enemies during the attack
	var attack_timer = get_tree().create_timer(attack_duration)

	while attack_timer.time_left > 0:
		for body in attack_area.get_overlapping_bodies():

			if body.is_in_group("enemies"):
				if not hit_enemies.has(body):
					hit_enemies.append(body)

					print("PLAYER HIT ENEMY: ", body.name)

					if body.has_method("take_damage"):
						body.take_damage(attack_damage)

		await get_tree().physics_frame

	is_attacking = false


func _on_attack_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies"):
		body.take_damage(attack_damage)



func take_damage(damage: int) -> void:
	if is_dead or is_invulnerable:
		return

	health -= damage

	if health <= 0:
		die()
		return

	# Brief damage flash
	anim.modulate = Color.RED

	await get_tree().create_timer(0.15).timeout

	if is_inside_tree() and not is_dead:
		anim.modulate = Color.WHITE

func die() -> void:
	if is_dead:
		return

	is_dead = true

	velocity = Vector2.ZERO
	is_attacking = false

	# Disable player collision
	body_collision.set_deferred("disabled", true)

	# Hide player
	anim.stop()
	anim.visible = false

	# Tell the main game scene that the player died
	died.emit()


func respawn() -> void:
	health = max_health
	is_dead = false

	# Return to original spawn position
	global_position = spawn_position
	velocity = Vector2.ZERO

	# Restore player
	anim.visible = true
	anim.modulate = Color.WHITE
	body_collision.set_deferred("disabled", false)

	is_attacking = false

	# Brief invulnerability after respawning
	is_invulnerable = true

	await get_tree().create_timer(1.0).timeout

	if is_inside_tree() and not is_dead:
		is_invulnerable = false

	print("Player respawned!")

func update_animations(direction: float) -> void:
	if not is_on_floor():
		anim.play("Jump")
	elif direction != 0:
		anim.play("Walk")
	else:
		anim.play("Idle")
