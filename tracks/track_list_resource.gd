@icon("res://rhythm/track_list_icon.svg")
class_name TrackList
extends Resource

@export var tracks: Array[Track]

func _init(_tracks: Array[Track] = []):
	tracks = _tracks
