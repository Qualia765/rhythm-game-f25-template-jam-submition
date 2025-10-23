@tool
extends Node3D

@export_tool_button("Save Chart") var save_chart_action = save_chart
@export_tool_button("Load Chart") var load_chart_action = load_chart
@export var chart_location: String
@export var speed: float = 1.
@export var note_entity_scene: PackedScene


func save_chart() -> void:
	var angles: Array[float] = []
	var timings: Array[float] = []
	var color_ids: Array[int] = []
	for child in get_children():
		timings.push_back(child.position.x / speed)
		angles.push_back(child.rotation.x)
		color_ids.push_back(child.color_id)
	
	var chart: Chart = ResourceLoader.load(chart_location)
	chart.note_angles = PackedFloat32Array(angles)
	chart.note_timings = PackedFloat64Array(timings)
	chart.note_color_ids = PackedInt32Array(color_ids)
	ResourceSaver.save(chart, chart_location)
	print("Chart Saved")


func load_chart() -> void:
	for child in get_children():
		child.queue_free()
	
	var chart: Chart = ResourceLoader.load(chart_location)
	
	for i in range(len(chart.note_timings)):
		var note_entity: NoteEntity = note_entity_scene.instantiate()
		note_entity.position.x = chart.note_timings[i] * speed
		note_entity.rotation.x = chart.note_angles[i]
		note_entity.color_id = chart.note_color_ids[i]
		var material: ShaderMaterial = note_entity.get_surface_override_material(0)
		material.set_shader_parameter(&"color1", chart.colors[chart.note_color_ids[i]*3])
		material.set_shader_parameter(&"color2", chart.colors[chart.note_color_ids[i]*3+1])
		material.set_shader_parameter(&"color3", chart.colors[chart.note_color_ids[i]*3+2])
		add_child(note_entity)
		note_entity.owner = get_tree().edited_scene_root
	
	print("Chart Saved")
	
