extends MeshInstance3D

@export var label_s: Label3D
@export var label_m: Label3D


func _on_referee_process(frame_state: FrameState) -> void:
	var size: float = frame_state.beat_offset + 1
	scale = Vector3(size, size, size)
	#label.text = str(frame_state.beat)
	var normalized_mouse: Vector2 = Vector2(0., 0.)
	
	#if frame_state.smoothed_mouse_velocity.length() > 250:
		#if frame_state.mouse_velocity.length() > 250:
			#label.text = "s m"
		#else:
			#label.text = "s _"
	#else:
		#if frame_state.mouse_velocity.length() > 250:
			#label.text = "_ m"
		#else:
			#label.text = "_ _"
	
	if frame_state.smoothed_mouse_velocity.length() > 200:
		normalized_mouse = frame_state.smoothed_mouse_velocity.normalized() * 0.4
	label_s.position.z = normalized_mouse.x
	label_s.position.y = -normalized_mouse.y
	
	normalized_mouse = Vector2(0., 0.)
	
	if frame_state.mouse_velocity.length() > 250:
		normalized_mouse = frame_state.mouse_velocity.normalized() * 0.4
	label_m.position.z = normalized_mouse.x
	label_m.position.y = -normalized_mouse.y
	
	#if  not frame_state.smoothed_mouse_velocity.is_zero_approx():
		#normalized_mouse = frame_state.smoothed_mouse_velocity / pow(frame_state.smoothed_mouse_velocity.length_squared(), 0.4) * 0.0625
	#label.position.z = normalized_mouse.x
	#label.position.y = -normalized_mouse.y
