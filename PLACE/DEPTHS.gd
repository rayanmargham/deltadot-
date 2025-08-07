extends Node2D

const DEPTH : Texture = preload("res://PLACE/IMAGE_DEPTH.png")

var siner = 0
var alpha = 0.2
var xstretch = 1
var ystretch = 1
var o_insurance = 0
@export var depth = 4 
@export var OBSPEED = 0.02
@export var b_insurance = -0.2

var s1 : Sprite2D
var s2 : Sprite2D
var s3 : Sprite2D
var s4 : Sprite2D
const ANCHOR = Vector2(320, 240)
func setup_sprite():
	var s = Sprite2D.new()
	s.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	s.centered = false
	s.texture = DEPTH
	s.modulate.a = 0
	add_child(s)
	return s
	

func _ready():
	OBSPEED = OBSPEED
	s1 = setup_sprite()
	s2 = setup_sprite()
	s3 = setup_sprite()
	s4 = setup_sprite()
	pass

func _process(delta):
	siner += 60 * delta
	if (OBSPEED > 0):
		alpha = sin(siner / 34) * 0.2
		
	ystretch += (OBSPEED * 0.2) * 2
	xstretch += (OBSPEED * 0.2) * 2
	
	if (b_insurance < 0):
		b_insurance += 0.01 * 60 * delta
		if b_insurance > 0:
			b_insurance = 0
	if (ystretch > 2):
		o_insurance += 0.01 * 60 * delta
		
		if(o_insurance >= 0.5):
			queue_free()
	if (siner > 2):
		_position_bits()

#var pos : Vector2 = Vector2(160, 120)
#var pos : Vector2 = Vector2(320, 240)
var pos : Vector2 = Vector2(ProjectSettings["display/window/size/viewport_width"]/2, ProjectSettings["display/window/size/viewport_height"]/2)

func _position_bits():
	s1.position = ANCHOR
	s2.position = ANCHOR
	s3.position = ANCHOR
	s4.position = ANCHOR
	
	var xscale = (1 + xstretch)*2
	var yscale = (1 + ystretch)*2
	
	var scale = Vector2(1 + xstretch, 1 + ystretch)
	s1.scale = scale
	s2.scale = Vector2(-scale.x, scale.y)
	s3.scale = Vector2(-scale.x, -scale.y)
	s4.scale = Vector2(scale.x, -scale.y)
	
	var a = clamp(((0.2 + alpha) - o_insurance) + b_insurance, 0.0, 1.0)
	s1.modulate.a = a
	s2.modulate.a = a
	s3.modulate.a = a
	s4.modulate.a = a
