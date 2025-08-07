extends Node2D

var state = 0
@onready var t = $Gastertype
var soul: PackedScene = preload("res://PLACE/DEVICE_SHOW.tscn")
var depths: PackedScene = preload("res://PLACE/PLACE_DEPTHS.tscn")
var pos : Vector2 = Vector2(ProjectSettings["display/window/size/viewport_width"]/2, ProjectSettings["display/window/size/viewport_height"]/2)
func _wh(typenode: Control):
	if pl && pl.is_running():
		pl.stop()
	var a = create_tween()
	a.tween_property(typenode, "modulate:a", 0, fadeout)
	a.play()
	pl = a
var fadeout = 0.5
var startfadeout = 0.5
var pl: Tween
func bring_back(typenode: Control):
	if pl && pl.is_running():
		pl.stop()
	var a = create_tween()
	pl = a
	a.tween_property(typenode, "modulate:a", 1, startfadeout)
	
	a.play()
func _ready() -> void:
	var meow = Timer.new()
	meow.wait_time = 0.6
	meow.timeout.connect(_do_sex)
	meow.one_shot = false
	meow.autostart = true
	t.ondone.connect(_wh)
	t.onstart.connect(bring_back)
	t.set_position(Vector2(pos.x / 5, pos.y / 2))
	t.sex.size = Vector2(500, 200)
	t.write_text("ARE /t0.15YOU/t0.3 THERE?", 0.1)
	add_child(meow)
func _do_sex():
	print("boo")
	push_warning("dont")
	match state:
		6:
			t.sex.text = ""
			fadeout = 1
			t.write_text("ARE WE/t0.25 CONN/t0.12ECTED?", 0.1)
		16:
			fadeout = 0.5
			var lll = soul.instantiate()
			lll.name = "IDENT"
			lll.position = pos
			add_child(lll)
			lll.play_appear()
		21:
			t.sex.text = ""
			fadeout = 1.5
			t.write_text("PERFECT.", 0.1)

		25:
			t.sex.text = ""
			
			
			t.write_text("WE MAY/t0.25 BEGIN.", 0.2)
		30:
			for i in get_children():
				if i.name == "IDENT":
					i.play_disappear()
		35:
			get_tree().change_scene_to_packed(depths)
	state += 1
