extends MeshInstance3D


func _on_referee_process(frame_state: FrameState) -> void:
	position.x = frame_state.t * frame_state.speed
	material_override.set_shader_parameter(&"showed", frame_state.smoothed_mouse_velocity.length() > Judge.MOUSE_SPEED_MINIMUM)
	material_override.set_shader_parameter(&"angle", -frame_state.smoothed_mouse_velocity.angle() / TAU)
