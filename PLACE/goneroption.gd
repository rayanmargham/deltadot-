class_name gonopttext extends RichTextLabel




@export var deselectedcol: Color = Color(1.0, 1.0, 1.0, 1.0)
@export var selectedcol: Color = Color.YELLOW
@export var selected: bool = false
@export var fontsize: int = 24
var textlab: RichTextLabel = null
func _init(font: Font, strr: String) -> void:
	bbcode_enabled = true
	text = strr
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	push_font_size(fontsize)
	add_theme_font_override("normal_font", font)
func _process(delta: float) -> void:

	if (selected):
		modulate = selectedcol
	else:
		modulate = deselectedcol
