extends HSlider

@export var label: Label

signal change_input_offset(offset: float)


func _ready():
	_on_value_changed(value)

func _on_value_changed(_value: float) -> void:
	var real_value = value
	label.text = str("Video-Input offset: ", real_value, "ms")
	change_input_offset.emit(real_value * 0.001)
