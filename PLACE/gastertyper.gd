extends Control





@onready var sex: RichTextLabel = $RichTextLabel

signal ondone
signal onstart
func write_text(string: String, interval: float):
	onstart.emit(self)
	var i = 0
	while i < string.length():
		if string[i] == " ":
			$RichTextLabel.text += string[i]
			i += 1
			continue
		
		
		if string[i] == '/':
			var cnt: int = 1
			if string[i + 1] == 't':
				var o = i + 2
				var num_str: String
				while o < string.length() and (string[o].is_valid_float() || (num_str.length() != 0 && string[o] == '.')):
					num_str += string[o]
					cnt += 1
					o += 1
				i += cnt + 1
				if (num_str.length() != 0):
					interval = num_str.to_float()
					print("interval now " + num_str)
					if string[i] != " ":
						await get_tree().create_timer(interval).timeout
		$RichTextLabel.text += string[i]
		i += 1
		await get_tree().create_timer(interval).timeout
	ondone.emit(self)
