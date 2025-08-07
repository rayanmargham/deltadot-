extends Node2D

@export var spacing: float = 20.0
@export var elements = []
@export var elementpos: Array[Array]
@export var goner: bool = false
@export var font: Font
@export var initpos: Vector2
@export var isimage: bool = false
@export var vertical: bool = false
@export var index = 0
@export var old_index = 0
@export var transition = false
@export var transtime = 0.1
signal transfinish
signal trans
signal transtart
signal selection
signal deselection
@export var handleinput = true
func _ready() -> void:
	if (!goner):
		push_error("unimpls")
		return
func create_option(goneropttext: gonopttext):

		elements.append(goneropttext)
		add_child(goneropttext)
var sinn = 0.0
@export var float_amplitude: float = 5.0
@export var float_period_x: float = 24.0
@export var float_period_y: float = 30.0
@export var locked_pulse_scale: float = 0.12
@export var base_scale: float = 1.0
func process_elements():
	for i in range(0, elements.size()):
		if (!isimage):
			var g: gonopttext = elements[i] as gonopttext
			if (!vertical):
				g.position = Vector2(elementpos[i][0].x + (spacing * i), elementpos[i][0].y)
				g.size = Vector2(elementpos[i][1].x, elementpos[i][1].y)
				g.scale = elementpos[i][2]
			else:
				
				g.position = Vector2(elementpos[i][0].x, elementpos[i][0].y + (spacing * i))
				g.size = Vector2(elementpos[i][1].x, elementpos[i][1].y)
				g.scale = elementpos[i][2]
func ontransfinish():
	transfinish.emit(self)
	transition = false
	var g: gonopttext = elements[old_index] as gonopttext
	g.selected = false
	old_index = index
func _input(event: InputEvent) -> void:
	if handleinput:
		var uporleft = "left"
		var downorright = "right"
		if vertical:
			uporleft = "up"
			downorright = "down"
		if event.is_action_pressed("select"):
			selection.emit(self)
		elif event.is_action_pressed("deselect"):
			deselection.emit(self)
		elif event.is_action_pressed(uporleft):
			if index > 0:
				index -= 1
		elif event.is_action_pressed(downorright):
			if index!= (clamp(elements.size() - 1, 0, 5000)):
				index += 1
func _process(delta: float) -> void:
	process_elements()
	if index < elements.size() && index == old_index:
		if (!isimage):
			var g: gonopttext = elements[index] as gonopttext
			g.selected = true
			
	if index == old_index && transition == true:
		transfinish.emit(self)
		transition = false
	if index != old_index:
		trans.emit(self)
		if transition == false:
			transition = true
			var tim = Timer.new()
			tim.wait_time = transtime
			tim.one_shot = true
			tim.timeout.connect(ontransfinish)
			tim.autostart = true
			add_child(tim)
			transtart.emit(self)
	sinn += delta * 24.0
	var float_x = sin(sinn / float_period_x) * float_amplitude
	var float_y = cos(sinn / float_period_y) * float_amplitude
	elementpos[0][0] = Vector2(float_x, float_y)
	var scale_val = base_scale
	var s1 = abs(sin(sinn / 16.0) / 2.0) * locked_pulse_scale
	var s2 = abs(sin(sinn / 21.0) / 2.0) * locked_pulse_scale
	scale_val += (s1 + s2) * 0.5
	elementpos[0][2] = Vector2.ONE * scale_val
	elementpos[3][2] = Vector2.ONE * scale_val
