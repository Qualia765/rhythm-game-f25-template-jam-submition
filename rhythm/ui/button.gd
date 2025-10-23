extends Button

@export var tracks: TrackList
@export var slider: Range
@export var label: Label

signal play_song_now(track: Track)

func get_selected_track() -> Track:
	return tracks.tracks[slider.value]

func _on_pressed() -> void:
	play_song_now.emit(get_selected_track())

func update_label_text():
	var track := get_selected_track()
	label.text = str(track)

func _on_h_slider_value_changed(_value: float) -> void:
	slider.max_value = tracks.tracks.size() - 1
	update_label_text()
