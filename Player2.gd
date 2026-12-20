extends CharacterBody2D
const SPEED = 200.0
var vida = 100
const JUMP_VELOCITY = -500.0
@export var Barra : ProgressBar
@export var HIT : AudioStreamPlayer2D
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if velocity.y>250:
		velocity.y=250
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept2") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left2", "ui_right2")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
func reset():
	position = Vector2(position.x,-700) 
	velocity = Vector2(0,velocity.y)
func dano(x):
	HIT.play()
	vida -= x
	if(vida<=0):
		vida = 100
		print("morreu 2")
		reset()
	Barra.value = vida
