extends Node2D

var frame = 0
var sc = preload("res://PLACE/DEVICE_DEPTH.tscn")
var odepth = 0
var d = 1
func _ready() -> void:
	var een = create_tween()
	een.tween_property($AudioStreamPlayer, "pitch_scale", 1, 2)
	een.play()
	print("PLACE DEPTHS REACHED.")
func _process(delta):
	odepth += 1
	frame += d
	if frame >= 20:
		var scc = sc.instantiate()
		scc.depth = 5 + odepth
		scc.OBSPEED = 0.01 * d
		if scc.depth >= 60000:
			scc.depth = 0
		add_child(scc)
		frame = 0
