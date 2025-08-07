# SoulAppearance.gd
extends Node2D

@export var soul_texture: Texture2D
@export var transition_duration: float = 0.7    # seconds for full appear/disappear
@export var t_min: float = -10.0                # the starting “hidden” t (<=0 for the initial bar shrinking)
var t_max: float = 0.0                           # set to half texture height in _ready()
var t: float = 0.0
var speed: float = 0.0                           # computed from duration

enum State { HIDDEN, APPEARING, VISIBLE, DISAPPEARING }
var state: State = State.HIDDEN
var center_offset: float = 0.0
@onready var blah = $AudioStreamPlayer
func _ready():
	if soul_texture:
		center_offset = soul_texture.get_height() * 0.5
		t_max = center_offset
		t = t_min
		# compute speed so that (t_max - t_min) is covered in transition_duration seconds
		if transition_duration > 0:
			speed = (t_max - t_min) / transition_duration
		else:
			speed = 0.0
	else:
		push_warning("No soul_texture assigned.")

func play_appear():
	blah.play()
	state = State.APPEARING

func play_disappear():
	blah.play()
	state = State.DISAPPEARING
var time = 0
func _process(delta):
	match state:
		State.APPEARING:
			t = min(t + speed * delta, t_max)
			if t >= t_max:
				t = t_max
				state = State.VISIBLE
		State.DISAPPEARING:
			t = max(t - speed * delta, t_min)
			if t <= t_min:
				t = t_min
				state = State.HIDDEN
		_:
			time += delta
			position.y += sin(time * 2) * delta * randf_range(0, 20)
			pass
	queue_redraw()  # ensure _draw is called with updated t

func _draw():
	if not soul_texture:
		return

	var tex_size = soul_texture.get_size()
	var sprite_width = tex_size.x
	var sprite_height = tex_size.y
	
	# Stage 1: t <= 0 — vertical streak / bar
	if t <= 0.0:
		var xs = 1.0 + (t / 10.0)
		xs = max(xs, 0.0)
		var width = sprite_width * xs
		var height = 800.0  # mimic the tall stretch
		var target_pos = Vector2(-width * 0.5, center_offset - 400.0)
		var target_rect = Rect2(target_pos, Vector2(width, height))
		var src_rect = Rect2(0.0, center_offset, sprite_width, 1.0)
		draw_texture_rect_region(soul_texture, target_rect, src_rect)
		
	
	# Stage 2: 0 < t < t_max — expanding / contracting center slice with glows
	elif t < t_max:
		# central slice
		var center_height = 1.0 + (t * 2.0)
		var src_y = center_offset - t
		src_y = clamp(src_y, 0.0, sprite_height - center_height)
		var src_rect_center = Rect2(0.0, src_y, sprite_width, center_height)
		var target_pos_center = Vector2(-sprite_width * 0.5, -t + center_offset)
		var target_rect_center = Rect2(target_pos_center, Vector2(sprite_width, center_height))
		draw_texture_rect_region(soul_texture, target_rect_center, src_rect_center)
		

		# top glow
		var src_y_top = center_offset - t - 1.0
		if src_y_top >= 0.0:
			var src_rect_top = Rect2(0.0, src_y_top, sprite_width, 1.0)
			var target_pos_top = Vector2(-sprite_width * 0.5, center_offset - t - 400.0)
			var target_rect_top = Rect2(target_pos_top, Vector2(sprite_width, 400.0))
			draw_texture_rect_region(soul_texture, target_rect_top, src_rect_top)
			

		# bottom glow
		var src_y_bot = center_offset + t
		if src_y_bot + 1.0 <= sprite_height:
			var src_rect_bot = Rect2(0.0, src_y_bot, sprite_width, 1.0)
			var target_pos_bot = Vector2(-sprite_width * 0.5, center_offset + t)
			var target_rect_bot = Rect2(target_pos_bot, Vector2(sprite_width, 400.0))
			draw_texture_rect_region(soul_texture, target_rect_bot, src_rect_bot)
			

	# Stage 3: full sprite (t >= t_max)
	else:
		var offset = Vector2(sprite_width * 0.5, sprite_height / 100)
		draw_texture_rect(soul_texture, Rect2(-offset, tex_size), false)
