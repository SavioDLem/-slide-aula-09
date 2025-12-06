extends CharacterBody3D

@export var move_speed: float = 6.0
@export var jump_speed: float = 6.5
@export var accel: float = 12.0
@export var air_control: float = 3.5

@export var camera_node: Node3D 

var gravity: float

func _ready() -> void:
	gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _physics_process(delta: float) -> void:
	# Gravidade
	if not is_on_floor():
		velocity.y -= gravity * delta
	if camera_node:
		if Input.is_action_pressed("ui_left"):
			camera_node.rotate_y(deg_to_rad(2))
		if Input.is_action_pressed("ui_right"):
			camera_node.rotate_y(deg_to_rad(-2))
			
	var input_dir_vec2 = Vector2(
		Input.get_action_strength("direita") - Input.get_action_strength("esquerda"),
		Input.get_action_strength("tras") - Input.get_action_strength("frente")
	)

	var wish_dir = Vector3.ZERO
	
	if input_dir_vec2.length() > 0.0 and camera_node:
		input_dir_vec2 = input_dir_vec2.normalized()
		
		var cam_basis = camera_node.global_transform.basis
		

		wish_dir = (cam_basis.x * input_dir_vec2.x) + (cam_basis.z * input_dir_vec2.y)
		wish_dir.y = 0.0 
		wish_dir = wish_dir.normalized()
	elif input_dir_vec2.length() > 0.0:
		input_dir_vec2 = input_dir_vec2.normalized()
		wish_dir = Vector3(input_dir_vec2.x, 0.0, input_dir_vec2.y)

	var target_vel = wish_dir * move_speed
	var lerp_factor = accel * delta if is_on_floor() else air_control * delta

	velocity.x = lerp(velocity.x, target_vel.x, clamp(lerp_factor, 0.0, 1.0))
	velocity.z = lerp(velocity.z, target_vel.z, clamp(lerp_factor, 0.0, 1.0))

	if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		velocity.y = jump_speed

	move_and_slide()

	if Vector2(velocity.x, velocity.z).length() > 0.05:
		var look = Vector3(velocity.x, 0, velocity.z).normalized()
		var target_yaw = atan2(-look.x, -look.z)
		var current_yaw = rotation.y
		rotation.y = lerp_angle(current_yaw, target_yaw, 8.0 * delta)
