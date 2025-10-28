extends HSlider

@export var label: Label

signal change_audio_offset(offset: float)


func _ready():
	_on_value_changed(value)

func _on_value_changed(_value: float) -> void:
	var real_value = value
	label.text = str("Video-Audio offset: ", real_value, "ms")
	change_audio_offset.emit(real_value * 0.001)
