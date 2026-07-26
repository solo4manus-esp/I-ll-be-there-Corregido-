extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
const SENSITIVITY = 0.002

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

@onready var spring_arm = $SpringArm3D

var mouse_captured = false

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	InputMap.add_action("forward")
	InputMap.add_action("back")
	InputMap.add_action("left")
	InputMap.add_action("right")
	
	var w = InputEventKey.new()
	w.keycode = KEY_W
	InputMap.action_add_event("forward", w)
	
	var s = InputEventKey.new()
	s.keycode = KEY_S
	InputMap.action_add_event("back", s)
	
	var a = InputEventKey.new()
	a.keycode = KEY_A
	InputMap.action_add_event("left", a)
	
	var d = InputEventKey.new()
	d.keycode = KEY_D
	InputMap.action_add_event("right", d)

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var input_dir = Input.get_vector("left", "right", "forward", "back")
	var direction = (spring_arm.global_transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			if event.pressed:
				mouse_captured = true
				Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
			else:
				mouse_captured = false
				Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	if event is InputEventMouseMotion and mouse_captured:
		rotate_y(-event.relative.x * SENSITIVITY)
		spring_arm.rotate_x(-event.relative.y * SENSITIVITY)
		spring_arm.rotation.x = clamp(spring_arm.rotation.x, -1.5, 1.5)
