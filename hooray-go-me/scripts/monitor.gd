extends ColorRect

@export var bar: ProgressBar
@export var text: Label
@export var timer: Timer
@export var game_music: AudioStreamPlayer
@export var samantha: AudioStreamPlayer
@export var win_sound: AudioStreamPlayer
@export var blimblo: Node2D
@export var loaded: Node2D

#var ram_popup := preload()
#var pump_popup := preload()
func _ready() -> void {
	game_music.play()
	timer.timeout.connect(end_game)
}

func _process(_delta: float) -> void {
	bar.value = 111.0/60.0 * (60.0 - timer.time_left)
	text.text = "Estimated Time Remaining: \n" + str(roundi(timer.time_left)) + " Seconds."
}

func end_game() -> void {
	game_music.stop()
	win_sound.play()
	win_sound.finished.connect(samantha.play)
	blimblo.visible = false
	loaded.visible = true
}
