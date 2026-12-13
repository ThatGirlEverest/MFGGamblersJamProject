extends PopupAlert

signal clicked
@export var button: Button

var clicking: bool = false
var click_time: float = 0.25

func _ready() -> void { 
	button.button_down.connect(click)
}

func click() -> void {
	if clicking: return
	clicked.emit()
	clicking = true
	animation = "down"
	await get_tree().create_timer(click_time).timeout
	animation = "up"
	clicking = false
}
