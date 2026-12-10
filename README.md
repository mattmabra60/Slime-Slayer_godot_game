# 2D Slime Survival – Combat Game

A 2D side-scrolling combat game developed using Godot Engine and GDScript. The player can move around the level, jump, and attack enemies using a swinging attack. Slime enemies are spawned into the level and use basic AI to locate and chase the player. Enemies can attack the player, take damage, and be defeated. Both the player and enemies have health systems, and enemies display a health bar that updates when they are hit. The game also includes a death screen and a respawn mechanic that allows the player to restart from their original spawn position by pressing R.

## Instructions for Build and Use

Steps to build and/or run the software:

1. Download and install Godot Engine 4.7.2 or a compatible Godot 4.x version.
2. Open Godot and import the project by selecting the folder containing the `project.godot` file.
3. Verify that the main game scene is configured as the project's Main Scene and that the enemy scene is assigned to the enemy spawner.
4. Press F5 or select Run Project to start the game.

Instructions for using the software:

1. Use A and D to move the player left and right.
2. Use Space to jump.
3. Use the left mouse button to perform a swinging attack against nearby enemies.
4. Avoid enemies as they pursue the player and attempt to deal damage.
5. Defeat enemies by attacking them until their health reaches zero.
6. If the player's health reaches zero, a death screen will appear.
7. Press R to respawn at the player's original starting position with restored health.

## Development Environment

To recreate the development environment, you need the following software and/or libraries with the specified versions:

* Godot Engine 4.7.2 Stable
* GDScript (Godot's built-in scripting language)
* Godot 2D physics and collision system
* Godot's built-in UI nodes, including ProgressBar, Control, and CanvasLayer
* A code editor (Godot's built-in script editor is sufficient)

No external libraries or third-party dependencies are currently required.

## Useful Websites to Learn More

I found these websites useful in developing this software:

* [Godot Engine Official Documentation](https://docs.godotengine.org/en/stable/)
* [Godot 2D Movement Overview](https://docs.godotengine.org/en/stable/tutorials/2d/2d_movement.html)
* [Godot CharacterBody2D Documentation](https://docs.godotengine.org/en/stable/classes/class_characterbody2d.html)
* [Godot Area2D Documentation](https://docs.godotengine.org/en/stable/classes/class_area2d.html)
* [Godot GDScript Documentation](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/index.html)

## Future Work

The following items I plan to fix, improve, and/or add to this project in the future:

* [ ] Add a player health bar to make it easier to track remaining health.
* [ ] Implement knockback when the player or an enemy is hit.
* [ ] Add invulnerability frames after the player takes damage.
* [ ] Add additional enemy animations, including walking(for other enemy types in other levels), attacking, and taking damage.
* [ ] Improve enemy AI so enemies can navigate more complex environments.
* [ ] Add more enemy types with different health, movement speeds, and attack behaviors.
* [ ] Improve the attack system so damage is timed to the actual swinging animation.
* [ ] Add sound effects and background music.
* [ ] Improve the death screen with additional visual effects and a restart option.
* [ ] Add camera boundaries and screen-shake effects during combat.
* [ ] Improve enemy spawning and prevent enemies from spawning on top of one another.
