extends PopupAlert


@export var one: AudioStreamPlayer
@export var two: AudioStreamPlayer
@export var three: AudioStreamPlayer
func _ready() -> void {
	var rand = randi_range(1, 3)
	match rand:
		1:
			one.play()
		2:
			two.play()
		3:
			three.play()
}
	
