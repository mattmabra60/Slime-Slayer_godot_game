
extends Node2D

@onready var player = $Player
@onready var death_screen = $CanvasLayer/DeathScreen


func _ready() -> void:
	# Hide death screen at game start
	death_screen.visible = false

	# Listen for player death
	player.died.connect(_on_player_died)


func _on_player_died() -> void:
	death_screen.visible = true


func _process(delta: float) -> void:

	# Respawn when R is pressed
	if player.is_dead and Input.is_action_just_pressed("respawn"):

		death_screen.visible = false

		player.respawn()
