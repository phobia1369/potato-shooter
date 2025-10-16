extends Area2D

var speed = 800

func _process(delta: float) -> void:
	position += Vector2.RIGHT.rotated(rotation) * speed * delta

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("mob"):
		body.die()
	queue_free()

func _on_timer_timeout() -> void:
	queue_free()
