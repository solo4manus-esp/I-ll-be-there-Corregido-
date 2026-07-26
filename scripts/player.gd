extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready():
	var jump = false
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
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
