@tool
extends MultiMeshInstance3D

@export_tool_button("Load Track") var load_track_action = load_track
@export var track: Track
@export var speed: float = 1.

func load_track() -> void:
	#var note_transforms: Array[Transform3D] = []
	#for instruction in chart.instructions: if instruction is ChartNote:
		#note_transforms.push_back(Transform3D(Basis.from_euler(Vector3(instruction.hit_angle, 0., 0.)), Vector3(instruction.time, 0, 0)))
	
	var beats :=  get_array_of_beats()
	
	multimesh.instance_count = beats.size()
	for i in range(beats.size()):
		multimesh.set_instance_transform(i, Transform3D(Basis.from_euler(Vector3(0., 0., PI/2)) * ((1. if (i % 4 == 0) else 0.) * 0.2 + (1. if (i % 2 == 0) else 0.) * 0.2 + 1.) , Vector3(beats[i] * speed, 0, 0)))


func get_array_of_beats() -> Array[float]:
	var beats: Array[float] = []
	var bpm_keys = track.bpm.keys()
	bpm_keys.sort()
	bpm_keys.push_back(1000000000000000000)
	var length = AudioStreamOggVorbis.load_from_file(track.audio_location).get_length()
	var t: float = 0
	for i in range(len(bpm_keys)):
		var bpm_key = bpm_keys[i]
		var next_bpm_key = bpm_keys[i+1]
		var specific_bpm = track.bpm[bpm_key]
		var seconds_per_beat: float = 60. / specific_bpm
		while t < next_bpm_key:
			beats.push_back(t)
			t += seconds_per_beat
			if t > length:
				return beats
	return beats


func _on_referee_process(frame_state: FrameState) -> void:
	var size: float = fmod(frame_state.beat_offset * 2., 1.) * 0.5 + 1.
	scale = Vector3(1., size, size)
