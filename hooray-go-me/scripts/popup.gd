class_name PopupAlert
extends AnimatedSprite2D

@export var label: Label
@export var time: float = 2.0

@export_multiline() var text: String

signal failed

func _ready() -> void {
	var start_size: Vector2 = scale
	var tweeny: Tween = create_tween().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_SPRING)
	scale = Vector2(0.0, 0.0)
	tweeny.tween_property(self, "scale", start_size, 0.2)
	label.text = text
	if get_tree(): await get_tree().create_timer(time).timeout
	clear_alert()
}

func clear_alert() -> void {
	queue_free.call_deferred()
}

func die() -> void {
	failed.emit()
}
