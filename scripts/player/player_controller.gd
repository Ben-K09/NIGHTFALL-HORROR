extends CharacterBody3D
class_name PlayerController

@export var walk_speed: float = 3.2
@export var sprint_speed: float = 5.0
@export var acceleration: float = 12.0
@export var gravity: float = 18.0
@export var mouse_sensitivity: float = 0.0018
@export var pitch_limit_degrees: float = 82.0

@onready var head: Node3D = $Head
@onready var interaction_ray: RayCast3D = $Head/Camera3D/InteractionRay

var _pitch: float = 0.0
var _controls_locked: bool = false

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		return
	if event is InputEventMouseButton and event.pressed and Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		return
	if _controls_locked:
		return
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		_pitch = clampf(_pitch - event.relative.y * mouse_sensitivity, deg_to_rad(-pitch_limit_degrees), deg_to_rad(pitch_limit_degrees))
		head.rotation.x = _pitch
	if event.is_action_pressed("interact"):
		_try_interact()

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = minf(velocity.y, 0.0)
	if not _controls_locked:
		var input_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
		var move_direction := (transform.basis * Vector3(input_vector.x, 0.0, input_vector.y)).normalized()
		var target_speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
		var target_velocity := move_direction * target_speed
		velocity.x = move_toward(velocity.x, target_velocity.x, acceleration * delta)
		velocity.z = move_toward(velocity.z, target_velocity.z, acceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, acceleration * delta)
		velocity.z = move_toward(velocity.z, 0.0, acceleration * delta)
	move_and_slide()

func _try_interact() -> void:
	interaction_ray.force_raycast_update()
	if not interaction_ray.is_colliding():
		return
	var target := interaction_ray.get_collider()
	if target != null and target.is_in_group("interactable") and target.has_method("interact"):
		target.interact(self)

func set_controls_locked(locked: bool) -> void:
	_controls_locked = locked
