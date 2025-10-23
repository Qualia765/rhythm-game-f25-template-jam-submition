class_name MouseInput extends Node

var _calculating_mouse_velocity: Vector2

var _smoothed_mouse_velocity: Vector2


# happens before process
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		_calculating_mouse_velocity += event.relative
	
	if Input.is_action_just_pressed("quit"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


func fill_frame_state(frame_state: FrameState) -> void:
	frame_state.mouse_velocity = _calculating_mouse_velocity / frame_state.delta
	_calculating_mouse_velocity = Vector2(0., 0.)
	_smoothed_mouse_velocity = experpv2(_smoothed_mouse_velocity, Vector2.ZERO, frame_state.delta * 10) # to make return to 0 center faster
	_smoothed_mouse_velocity = experpv2(_smoothed_mouse_velocity, frame_state.mouse_velocity, frame_state.delta * 10) # after the return to zero such that the simple's impact is diluted as little as possiblee
	frame_state.smoothed_mouse_velocity = _smoothed_mouse_velocity * 1.25 # to make behave simularly to simple at length thresholds


## EXPonetial intERPolation for Vector 2
func experpv2(a: Vector2, b: Vector2, t: float) -> Vector2:
	return b+(a-b)*exp(-t)
