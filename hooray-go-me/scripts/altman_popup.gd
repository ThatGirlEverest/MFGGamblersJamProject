extends PopupAlert


@export var one: AudioStreamPlayer
@export var two: AudioStreamPlayer
@export var three: AudioStreamPlayer
var target_pos: Marker2D

var altman := preload("res://scenes/popups/ram_altman.tscn")
func _ready() -> void {
	visible = false
	await get_tree().process_frame
	visible = true
	super()
	var rand := randi_range(1, 3)
	var rot := randf_range(0, 2 * PI)
	var new_alt := altman.instantiate()
	get_parent().add_child(new_alt)
	new_alt.global_position = target_pos.global_position + 500 * Vector2(cos(rot), sin(rot))
	new_alt.dying.connect(queue_free)
	new_alt.target_pos = target_pos
	match rand:
		1:
			one.reparent(get_parent())
			one.play()
		2:
			two.reparent(get_parent())
			two.play()
		3:
			three.reparent(get_parent())
			three.play()
}
	
