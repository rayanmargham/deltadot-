@tool
extends Node2D

var sinn = 0.0
@export var float_amplitude: float = 2.0
@export var float_period_x: float = 24.0
@export var float_period_y: float = 30.0
@export var locked_pulse_scale: float = 0.12
@export var base_scale: float = 1.0
@export var init_pos: Vector2 = Vector2(-0.0666, -0.0)
func _process(delta: float) -> void:
	sinn += delta * 24.0
	var float_x = sin(sinn / float_period_x) * float_amplitude
	var float_y = cos(sinn / float_period_y) * float_amplitude
	position = init_pos + Vector2(float_x, float_y)
	var scale_val = base_scale
	var s1 = abs(sin(sinn / 16.0) / 2.0) * locked_pulse_scale
	var s2 = abs(sin(sinn / 21.0) / 2.0) * locked_pulse_scale
	scale_val += (s1 + s2) * 0.5
	scale = Vector2.ONE * scale_val
