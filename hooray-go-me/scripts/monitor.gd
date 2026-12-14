extends ColorRect

@export var bar: ProgressBar
@export var text: Label
@export var timer: Timer
@export var game_music: AudioStreamPlayer
@export var samantha: AudioStreamPlayer
@export var win_sound: AudioStreamPlayer
@export var blimblo: Node2D
@export var loaded: Node2D
@export var mid: Marker2D
@export var pc :Marker2D
@export var pc_sprite: AnimatedSprite2D

var ram_popup := preload("res://scenes/popups/ram.tscn")
var pump_popup := preload("res://scenes/popups/pump.tscn")
var alt_alert := preload("res://scenes/popups/alt_alert.tscn")
var heat_alert := preload("res://scenes/popups/overheat.tscn")
var pump_spawned: bool = false
var ram_spawned: bool = false
var altman_delay: float = 5.0
var can_spawn: bool = true
var can_heat: bool = false
var heat_cooldown: bool = false
var heat: float = 0.0
var won: bool = false

func _ready() -> void {
	game_music.play()
	timer.timeout.connect(end_game)
	%Pump.clicked.connect(func() {heat /= 2.0})
}

func _process(delta: float) -> void {
	heat += (delta / 10.0) / (60 / (61 - timer.time_left))
	heat = clamp(heat, 0.0, 1.0)
	if heat == 1.0:
		fucking_fail()
		return
	if won: heat = 0.0
	print(heat)
	pc_sprite.modulate = Color(1.0, 1.0 - heat, 1.0 - heat)
	bar.value = 111.0/60.0 * (60.0 - timer.time_left)
	text.text = "Estimated Time Remaining: blorp" + str(roundi(timer.time_left)) + " Seconds."
	if heat > 0.5 {can_heat = true} else {can_heat = false}
	spawn_heat_warning()
	if timer.time_left < 50.0 and not timer.is_stopped():
		spawn_ram_altman()
		if not ram_spawned {
			ram_spawned = true
			var thing := ram_popup.instantiate()
			blimblo.add_child(thing)
			thing.global_position = mid.global_position
			thing.failed.connect(fucking_fail)
		}
}

func fucking_fail() -> void {
	if won: return
	get_tree().change_scene_to_file("res://scenes/skissue.tscn")
}

func end_game() -> void {
	game_music.stop()
	win_sound.play()
	win_sound.finished.connect(samantha.play)
	blimblo.visible = false
	loaded.visible = true
	won = true
}

func spawn_ram_altman() -> void {
	if not can_spawn: return
	can_spawn = false
	var new_alert := alt_alert.instantiate()
	blimblo.add_child(new_alert)
	new_alert.global_position = mid.global_position + Vector2(randf_range(-150, 150), randf_range(-100, 100))
	new_alert.target_pos = mid
	await get_tree().create_timer(altman_delay).timeout
	can_spawn = true
	altman_delay /= 1.1
}

func spawn_heat_warning() -> void {
	print(1)
	print(heat_cooldown)
	print(can_heat)
	if heat_cooldown: return
	if not can_heat: return
	print(2)
	heat_cooldown = true
	var guy = heat_alert.instantiate()
	guy.global_position = pc_sprite.global_position# + Vector2(randf_range(-50, 50), randf_range(-30, 30))
	blimblo.add_child(guy)
	await get_tree().create_timer(0.3).timeout
	heat_cooldown = false
}
