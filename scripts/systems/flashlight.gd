extends SpotLight3D
class_name PlayerFlashlight

@export var battery_seconds: float = 240.0
var _battery_remaining: float
var _is_on: bool = true

signal battery_changed(remaining: float, total: float)
signal flashlight_state_changed(is_on: bool)

func _ready() -> void:
	_battery_remaining = battery_seconds
	visible = _is_on

func _process(delta: float) -> void:
	if _is_on:
		_battery_remaining = maxf(0.0, _battery_remaining - delta)
		if _battery_remaining <= 0.0:
			_set_enabled(false)
		battery_changed.emit(_battery_remaining, battery_seconds)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_flashlight"):
		_set_enabled(not _is_on and _battery_remaining > 0.0)

func _set_enabled(enabled: bool) -> void:
	_is_on = enabled
	visible = enabled
	flashlight_state_changed.emit(_is_on)
