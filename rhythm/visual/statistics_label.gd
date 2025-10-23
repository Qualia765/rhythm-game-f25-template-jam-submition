extends Label


func _on_referee_process(frame_state: FrameState) -> void:
	if frame_state.playing_song:
		text = str("=== Statistics ===",
			"\nBeat: ", frame_state.beat,
			"\nHit Accuracy: ", frame_state.scorecard.get_hit_accuracy(),
			"\nAvg Temporal Offset: ", frame_state.scorecard.get_average_temporal_offset(),
			"\nAvg Angle Offset ", frame_state.scorecard.get_average_angle_offset(),
			"\nAvg Temporal Error: ", frame_state.scorecard.get_average_temporal_error(),
			"\nAvg Angle Error: ", frame_state.scorecard.get_average_angle_error(),
			"\nHits: ", frame_state.scorecard.hits,
			"\nMisses: ", frame_state.scorecard.misses,
			"\nCombo: ", frame_state.scorecard.combo
		)
	else:
		text = "Press Play To Begin!"
