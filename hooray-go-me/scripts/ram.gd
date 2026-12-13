extends PopupAlert

@export var area: Area2D
func _ready() -> void:
	super()
	area.area_entered.connect(func(_yay: Area2D): die())
