class_name Judge extends Node

@export var chart: Chart
var scorecard: Scorecard = null

const TEMPORAL_ERROR_MARGIN: float = 0.15 # 150ms
const ANGULAR_ERROR_MARGIN: float = PI / 2.
const MOUSE_SPEED_MINIMUM: float = 250.

signal note_judged(note_index: int, frame_state: FrameState)

var lowest_judgment_index: int = 0

var input_offset: float = 0

func load_new_chart(chart_: Chart):
	chart = chart_
	scorecard = Scorecard.new(chart)
	lowest_judgment_index = 0
	return scorecard


func process_and_fill_frame_state(frame_state: FrameState) -> void:
	if not frame_state.playing_song: return
	var lower_bound := frame_state.previous_t - TEMPORAL_ERROR_MARGIN + input_offset
	var upper_bound := frame_state.t + TEMPORAL_ERROR_MARGIN + input_offset
	var compared_t: float = lerp(frame_state.t, frame_state.previous_t, 0.5)
	
	# simple mouse velocity: Smoothness: C; Latency A
	# smoothed mouse velocity: Smoothness: A; Latency B+ (for back and forths, 30% of the time its 1 frame slower)
	# Using simple mouse movement because it latency is moore important than smoothness
	# With more work, it probably could be made suprior in every way, but not worth atm
	var mouse_fast_enough: bool = frame_state.smoothed_mouse_velocity.length() > MOUSE_SPEED_MINIMUM
	var mouse_angle: float = -frame_state.smoothed_mouse_velocity.angle() # minus cause y is down for mouse
	
	# need to set this before doing the loop because the loop will emit signals with the frame_state in ti
	frame_state.scorecard = scorecard
	
	var i: int = lowest_judgment_index
	while true:
		if i >= chart.note_timings.size(): # at end of song and all done
			break
		
		if scorecard.note_status[i] != Scorecard.NoteStateEnum.WAITING:
			# already judge this one (in a previous frame)
			if i == lowest_judgment_index:
				lowest_judgment_index += 1
				assert(false, "lowest_judgment_index should already be incremented so this should be unreachable")
			continue
		
		var timing: float =  chart.note_timings[i]
		
		if timing > upper_bound: # done searching
			break
		
		if timing < lower_bound:
			# MISS
			scorecard.miss_note(i)
			note_judged.emit(i, frame_state)
			lowest_judgment_index += 1
		else:
			if not mouse_fast_enough:
				# when over the lower bound and not moving fast enough there is nothing left todo
				break
			else:
				var note_angle_difference: float = angle_difference(mouse_angle, chart.note_angles[i])
				if abs(note_angle_difference) <= ANGULAR_ERROR_MARGIN:
					# HIT
					var temporal_difference: float = compared_t - timing
					scorecard.hit_note(i, temporal_difference, note_angle_difference)
					note_judged.emit(i, frame_state)
					if i == lowest_judgment_index:
						lowest_judgment_index += 1
		
		i += 1


func _on_referee_play_chart_now(chart_: Chart) -> void:
	load_new_chart(chart_)


func _on_input_offset_slider_change_input_offset(offset: float) -> void:
	input_offset = offset
