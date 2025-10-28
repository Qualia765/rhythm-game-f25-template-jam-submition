@tool
extends Node3D

@export_tool_button("Save Chart") var save_chart_action = save_chart
@export_tool_button("Load Chart") var load_chart_action = load_chart
@export var chart_location: String
@export var speed: float = 1.
@export var note_entity_scene: PackedScene

class SingleNote:
	var angle: float
	var timing: float
	var color_id: int
	
	func _init(angle_: float = 0., timing_: float = 0., color_id_: int = 0) -> void:
		self.angle = angle_
		self.timing = timing_
		self.color_id = color_id_

func save_chart() -> void:
	var notes: Array[SingleNote] = []
	for child in get_children():
		notes.push_back(SingleNote.new(child.rotation.x, child.position.x / speed, child.color_id))
	
	notes.sort_custom(func (a: SingleNote, b: SingleNote) -> bool: return a.timing < b.timing)
	
	var chart: Chart = ResourceLoader.load(chart_location)
	chart.note_angles.resize(notes.size())
	chart.note_timings.resize(notes.size())
	chart.note_color_ids.resize(notes.size())
	var i: int = 0
	for note: SingleNote in notes:
		chart.note_angles[i] = note.angle
		chart.note_timings[i] = note.timing
		chart.note_color_ids[i] = note.color_id
		i += 1
	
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
	
	print("Chart Loaded")
	
