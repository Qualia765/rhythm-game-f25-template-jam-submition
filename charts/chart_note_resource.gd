class_name ChartNote extends Resource

@export var time: float = 0.
@export_range(0., TAU) var hit_angle: float = 0.

func _init(_time := 0., _hit_angle := 0.):
	time = _time
	hit_angle = _hit_angle
