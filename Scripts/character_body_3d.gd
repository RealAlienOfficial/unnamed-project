extends CharacterBody3D
signal Jumped

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

@export var mouse_sensitivity: float = 0.2

@onready var camera_3d: Camera3D = $MeshInstance3D/Camera3D


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		Jumped.emit()

	move_and_slide()