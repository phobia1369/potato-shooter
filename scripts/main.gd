extends Node2D

@export var mob_scene : PackedScene
@onready var spawn_location: PathFollow2D = $SpawnPath/SpawnLocation

var score = 0
var score_step = 1
var wave_number = 1
var spawn_count = 4
var mobs_remaining

func _ready() -> void:
	spawn_mob()


func on_mob_hit():
	score += score_step
	$Score.text = "Score : " + str(score)
	
	mobs_remaining -= 1
	
	if mobs_remaining == 0:
		spawn_count += 2
		score_step += 1
		wave_number += 1
		
		$WaveCounter.text = "Wave : " + str(wave_number)
		spawn_mob()



func _on_player_game_ober() -> void:
	
	$GameOver.show()
	await get_tree().create_timer(1.3).timeout 
	get_tree().reload_current_scene()

func spawn_mob():
	
	mobs_remaining = spawn_count
	
	for i in range(spawn_count):
		var mob = mob_scene.instantiate()
		
		mob.died.connect(on_mob_hit)
		
		add_child(mob)
		
		spawn_location.progress_ratio = randf()
		mob.global_position =  spawn_location.global_position
