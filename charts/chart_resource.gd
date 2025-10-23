class_name Chart extends Resource

@export var track: Track
#@export var instructions: Array[ChartNote] = []

@export var note_timings := PackedFloat64Array([])
@export var note_angles := PackedFloat32Array([])
@export var note_color_ids := PackedInt32Array([])
@export var colors := PackedColorArray([Color(0., 0., 1.), Color(1., 0., 0.), Color(0., 1., 0.)])

func _init(
		track_ := Track.new(),
		note_timings_ := PackedFloat64Array([]),
		note_angles_ := PackedFloat32Array([]),
		note_color_ids_ := PackedInt32Array([]),
		colors_ := PackedColorArray([Color(0., 0., 1.), Color(1., 0., 0.), Color(0., 1., 0.)])
	):
	track = track_
	note_timings = note_timings_
	note_angles = note_angles_
	note_color_ids = note_color_ids_
	colors = colors_
