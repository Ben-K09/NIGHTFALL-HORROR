extends Node3D
## Builds the first NIGHTFALL hospital greybox from reusable primitive pieces.
## Replace these blockout meshes with licensed art assets after gameplay is validated.

const WALL := Vector3(0.22, 3.2, 0.22)
const WALL_MAT := preload("res://")
var wall_material: StandardMaterial3D
var floor_material: StandardMaterial3D
var trim_material: StandardMaterial3D
var light_material: StandardMaterial3D

func _ready() -> void:
	_make_materials()
	_build_hospital()

func _make_materials() -> void:
	wall_material = StandardMaterial3D.new()
	wall_material.albedo_color = Color(0.30, 0.33, 0.34)
	wall_material.roughness = 0.92
	floor_material = StandardMaterial3D.new()
	floor_material.albedo_color = Color(0.12, 0.14, 0.15)
	floor_material.roughness = 0.96
	trim_material = StandardMaterial3D.new()
	trim_material.albedo_color = Color(0.055, 0.065, 0.07)
	trim_material.roughness = 0.8
	light_material = StandardMaterial3D.new()
	light_material.albedo_color = Color(0.68, 0.72, 0.68)
	light_material.emission_enabled = true
	light_material.emission = Color(0.34, 0.39, 0.34)
	light_material.emission_energy_multiplier = 0.45

func _build_hospital() -> void:
	_add_box("Main corridor floor", Vector3(0, -0.12, -5), Vector3(5.2, 0.24, 22), floor_material)
	_add_box("Corridor ceiling", Vector3(0, 3.25, -5), Vector3(5.2, 0.18, 22), wall_material)
	_add_box("Left corridor wall front", Vector3(-2.6, 1.5, 2), Vector3(0.22, 3, 6), wall_material)
	_add_box("Left corridor wall middle", Vector3(-2.6, 1.5, -7), Vector3(0.22, 3, 4), wall_material)
	_add_box("Left corridor wall rear", Vector3(-2.6, 1.5, -15), Vector3(0.22, 3, 2), wall_material)
	_add_box("Right corridor wall front", Vector3(2.6, 1.5, 2), Vector3(0.22, 3, 6), wall_material)
	_add_box("Right corridor wall middle", Vector3(2.6, 1.5, -7), Vector3(0.22, 3, 4), wall_material)
	_add_box("Right corridor wall rear", Vector3(2.6, 1.5, -15), Vector3(0.22, 3, 2), wall_material)
	_add_box("End wall", Vector3(0, 1.5, -16), Vector3(5.2, 3, 0.22), wall_material)

	_build_patient_room("Patient room A", Vector3(-5.2, 0, -3), true)
	_build_patient_room("Patient room B", Vector3(5.2, 0, -11), false)
	_add_box("Reception counter", Vector3(0, 0.55, 1.1), Vector3(3.1, 1.1, 0.75), trim_material)
	_add_box("Reception counter top", Vector3(0, 1.14, 1.1), Vector3(3.25, 0.12, 0.82), wall_material)
	_add_box("Entrance threshold", Vector3(0, 0.04, 5.5), Vector3(5.2, 0.12, 0.5), trim_material)

	for z in [-1.0, -5.0, -9.0, -13.0]:
		_add_box("Ceiling light", Vector3(0, 3.13, z), Vector3(1.35, 0.06, 0.42), light_material)
		var lamp := OmniLight3D.new()
		lamp.position = Vector3(0, 2.85, z)
		lamp.light_color = Color(0.72, 0.78, 0.7)
		lamp.light_energy = 0.42
		lamp.omni_range = 6.5
		lamp.shadow_enabled = false
		add_child(lamp)

	_add_sign("RECEPTION", Vector3(0, 2.2, 0.0))
	_add_sign("WARD A", Vector3(-2.42, 2.15, -3.0), true)
	_add_sign("WARD B", Vector3(2.42, 2.15, -11.0), true)

func _build_patient_room(room_name: String, center: Vector3, left_side: bool) -> void:
	var side := -1.0 if left_side else 1.0
	var cx := center.x
	var cz := center.z
	_add_box(room_name + " floor", Vector3(cx, -0.12, cz), Vector3(5.0, 0.24, 6.0), floor_material)
	_add_box(room_name + " ceiling", Vector3(cx, 3.25, cz), Vector3(5.0, 0.18, 6.0), wall_material)
	_add_box(room_name + " outer wall", Vector3(cx + side * 2.5, 1.5, cz), Vector3(0.22, 3, 6), wall_material)
	_add_box(room_name + " back wall", Vector3(cx, 1.5, cz - 3.0), Vector3(5.0, 3, 0.22), wall_material)
	_add_box(room_name + " front wall", Vector3(cx, 1.5, cz + 3.0), Vector3(5.0, 3, 0.22), wall_material)
	_add_box(room_name + " bed base", Vector3(cx + side * 0.65, 0.32, cz - 0.45), Vector3(1.35, 0.55, 2.35), trim_material)
	_add_box(room_name + " mattress", Vector3(cx + side * 0.65, 0.68, cz - 0.45), Vector3(1.42, 0.22, 2.4), wall_material)
	_add_box(room_name + " pillow", Vector3(cx + side * 0.65, 0.84, cz + 0.48), Vector3(1.0, 0.16, 0.48), wall_material)
	_add_box(room_name + " bedside cabinet", Vector3(cx - side * 1.45, 0.42, cz + 0.25), Vector3(0.65, 0.84, 0.65), trim_material)
	_add_box(room_name + " ceiling light", Vector3(cx, 3.12, cz), Vector3(1.1, 0.06, 0.35), light_material)

func _add_box(object_name: String, position: Vector3, size: Vector3, material: Material) -> StaticBody3D:
	var body := StaticBody3D.new()
	body.name = object_name
	body.position = position
	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh_instance.mesh = mesh
	mesh_instance.material_override = material
	body.add_child(mesh_instance)
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	collision.shape = shape
	body.add_child(collision)
	add_child(body)
	return body

func _add_sign(label_text: String, position: Vector3, face_left: bool = false) -> void:
	var label := Label3D.new()
	label.text = label_text
	label.position = position
	label.font_size = 30
	label.modulate = Color(0.7, 0.76, 0.72)
	if face_left:
		label.rotation.y = PI if position.x < 0 else 0.0
	add_child(label)
