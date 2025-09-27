extends Sprite2D

var speed: float = 100.0

func _process(delta: float) -> void:
	var direction = Vector2(1, .5)
	position += direction * delta * speed
