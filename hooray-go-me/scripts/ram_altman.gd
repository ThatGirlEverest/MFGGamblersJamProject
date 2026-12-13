extends Sprite2D

var speed: float = 75.0

func _physics_process(delta: float) -> void:
	position.x = move_toward(position.x, 576, delta * speed)
	position.y = move_toward(position.x, 324, delta * speed)
