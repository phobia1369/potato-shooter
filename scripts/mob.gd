extends CharacterBody2D
 
@export var speed = 200
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

var player = null

signal died

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")


func _physics_process(_delta: float) -> void:
	if not is_instance_valid(player):
		return
	
	var dir = (player.global_position - global_position).normalized()
	velocity = dir * speed
	
	move_and_slide()
	
	$AnimatedSprite2D.play("running")
	if velocity.x > 0:
		$AnimatedSprite2D.flip_h = false
	elif velocity.x < 0:
		$AnimatedSprite2D.flip_h = true


func die():
	collision_shape.set_deferred("disabled", true)
	$AnimatedSprite2D.play("dead")
	set_physics_process(false)
	await get_tree().create_timer(0.3).timeout 
	died.emit()
	queue_free()
