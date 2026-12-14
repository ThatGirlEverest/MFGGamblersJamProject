extends Sprite2D

var speed: float = 75.0
@export var button: Button
var target_pos: Marker2D
signal dying

func _ready() -> void {
	button.button_down.connect(func() {
		queue_free.call_deferred()
		dying.emit()
	})
}
func _physics_process(delta: float) -> void:
	global_position = global_position.move_toward(target_pos.global_position, delta * speed)
