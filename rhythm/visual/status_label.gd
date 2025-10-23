extends Label3D

var appear_t: float = -1.
const perfect_temporal_offset: float = 0.035 # 35ms
const perfect_angle_offset: float = PI/16 # 35ms

func _on_judge_note_judged(note_index: int, frame_state: FrameState) -> void:
	appear_t = frame_state.t
	match frame_state.scorecard.note_status[note_index]:
		Scorecard.NoteStateEnum.MISS:
			text = "Miss"
			modulate = Color.from_rgba8(168, 91, 118, 255)
		Scorecard.NoteStateEnum.HIT:
			if frame_state.scorecard.note_temporal_accuracy[note_index] > perfect_temporal_offset:
				text = "Late"
				modulate = Color.from_rgba8(147, 131, 79, 255)
			elif frame_state.scorecard.note_temporal_accuracy[note_index] < -perfect_temporal_offset:
				text = "Early"
				modulate = Color.from_rgba8(110, 127, 192, 255)
			elif abs(frame_state.scorecard.note_angle_accuracy[note_index]) > perfect_angle_offset:
				text = "Hit"
				modulate = Color.from_rgba8(73, 139, 127, 255)
			else:
				text = "Perfect"
				modulate = Color.from_rgba8(255, 255, 255, 255)
		_:
			assert(false, "When a note is judged, it should be marked as miss or hit")


func _on_referee_process(frame_state: FrameState) -> void:
	var a: float = min((frame_state.t - appear_t) * 2, 1.)
	var size: float = -20.25 * a*a*a*a*a + 54 * a*a*a*a -47.25 * a*a*a + 12 * a*a + a + 0.5
	scale = Vector3(size, size, size)


func _on_referee_play_chart_now(_chart: Chart) -> void:
	appear_t = -1.
