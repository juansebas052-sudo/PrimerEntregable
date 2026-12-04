extends Node
@export var mob_scene: PackedScene
var score

@onready var deathsound: AudioStreamPlayer2D = $deathsound


# Called when the node enters the scene tree for the first time.

func new_game():
	score = 0
	$HUB.update_score(score)
	$HUB.show_message("Get Ready")
	$Player.start($StartPosition.position)
	$StartTimer.start()
	get_tree().call_group("mobs", "queue_free")
	$music.play()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.


func _on_player_hit():
	$ScoreTimer.stop()
	$MobTimer.stop()
	$HUB.show_game_over()
	$music.stop()
	deathsound.play()


func _on_mob_timer_timeout() -> void:
	# Create a new instance of the Mob scene.
	var mob = mob_scene.instantiate()

	# Choose a random location on Path2D.
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()

	# Set the mob's position to the random location.
	mob.position = mob_spawn_location.position

	# Set the mob's direction perpendicular to the path direction.
	var direction = mob_spawn_location.rotation + PI / 2

	# Add some randomness to the direction.
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction

	# Choose the velocity for the mob.
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)

	# Spawn the mob by adding it to the Main scene.
	add_child(mob)

func _on_score_timer_timeout() -> void:
	score += 1 # Replace with function body.
	$HUB.update_score(score)


func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	$ScoreTimer.start() # Replace with function body.
	

	



	# Replace with function body.
	
