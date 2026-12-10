
extends Node2D

@export var enemy_scene: PackedScene


func _on_timer_timeout() -> void:

	if enemy_scene == null:
		print("ERROR: No enemy scene assigned!")
		return

	var enemy = enemy_scene.instantiate()

	get_parent().add_child(enemy)

	enemy.global_position = global_position

	print("Enemy spawned at: ", enemy.global_position)
