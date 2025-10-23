class_name Scorecard extends RefCounted


enum NoteStateEnum {WAITING = 0, HIT = 1, MISS = 2}

var note_status := PackedByteArray([])
# the value inside of these should be disregarded unless note status is hit
var note_temporal_accuracy := PackedFloat32Array([])
var note_angle_accuracy := PackedFloat32Array([])

var misses: int = 0
var hits: int = 0
var combo: int = 0
var temporal_error_displacement: float = 0.
var angle_error_displacement: float = 0.
var temporal_error_cumulative: float = 0.
var angle_error_cumulative: float = 0.


func _init(chart_reference := Chart.new()):
	note_status = PackedByteArray([])
	note_temporal_accuracy = PackedFloat32Array([])
	note_angle_accuracy = PackedFloat32Array([])
	note_status.resize(chart_reference.note_timings.size())
	note_temporal_accuracy.resize(chart_reference.note_timings.size())
	note_angle_accuracy.resize(chart_reference.note_timings.size())
	note_status.fill(NoteStateEnum.WAITING)
	note_temporal_accuracy.fill(0.)
	note_angle_accuracy.fill(0.)
	
	misses = 0
	hits = 0
	combo = 0
	temporal_error_displacement = 0.
	angle_error_displacement = 0.
	temporal_error_cumulative = 0.
	angle_error_cumulative = 0.


func miss_note(index: int) -> void:
	assert(index < note_status.size(), "Cant miss a note not in the chart!")
	note_status[index] = NoteStateEnum.MISS
	misses += 1
	combo = 0


func hit_note(index: int, temportal_accuracy: float, angle_accuracy: float) -> void:
	assert(index < note_status.size(), "Cant hit a note not in the chart!")
	note_status[index] = NoteStateEnum.HIT
	note_temporal_accuracy[index] = temportal_accuracy
	note_angle_accuracy[index] = angle_accuracy
	hits += 1
	combo += 1
	temporal_error_displacement += temportal_accuracy
	angle_error_displacement += angle_accuracy
	temporal_error_cumulative += abs(temportal_accuracy)
	angle_error_cumulative += abs(angle_accuracy)


func get_hit_accuracy() -> float:
	if hits + misses == 0:
		return 1.
	else:
		return float(hits) / (hits + misses)

func get_average_temporal_offset() -> float:
	if hits == 0:
		return 0.
	else:
		return temporal_error_displacement / hits

func get_average_angle_offset() -> float:
	if hits == 0:
		return 0.
	else:
		return angle_error_displacement / hits

func get_average_temporal_error() -> float:
	if hits == 0:
		return 0.
	else:
		return temporal_error_cumulative / hits

func get_average_angle_error() -> float:
	if hits == 0:
		return 0.
	else:
		return angle_error_cumulative / hits
