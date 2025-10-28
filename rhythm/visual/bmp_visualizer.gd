extends MeshInstance3D

@export var label_s: Label3D
@export var label_m: Label3D


func _on_referee_process(frame_state: FrameState) -> void:
	var size: float = frame_state.beat_offset + 1
	scale = Vector3(size, size, size)
