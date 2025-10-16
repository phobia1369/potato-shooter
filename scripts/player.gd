extends CharacterBody2D

signal game_ober

@export var speed = 600
@export var bullet_scene : PackedScene

#these numbers match grass thingy
@export var min_x: float = 450
@export var max_x: float = 1400
@export var min_y: float = 60
@export var max_y: float = 1000

@onready var anim_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var gun = $Gun
@onready var muzzle = $Gun/Muzzle

func _physics_process(_delta: float) -> void:
	handle_movement()
	handle_animations()
	move_and_slide()
	
	position.x = clamp(position.x, min_x, max_x)
	position.y = clamp(position.y, min_y, max_y)
	
	
	var collision = get_last_slide_collision()
	if collision and collision.get_collider().is_in_group("mob"):
		die()

func _unhandled_input(event):
	if event.is_action_pressed("shoot"):
		spawn_bullet()

func handle_movement():
	var direction = Input.get_vector("move_left","move_right","move_up","move_down")
	velocity = direction * speed

func handle_animations():
	if velocity == Vector2.ZERO:
		anim_sprite.play("idle")
	else:
		anim_sprite.play("running")
	
	var mouse_pos = get_global_mouse_position()
	anim_sprite.flip_h = (mouse_pos.x < global_position.x)

func spawn_bullet():
	var bullet = bullet_scene.instantiate()
	get_parent().add_child(bullet)
	bullet.global_position = muzzle.global_position
	bullet.global_rotation = muzzle.global_rotation

func die():
	set_physics_process(false)
	game_ober.emit()
	
	
