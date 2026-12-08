extends CharacterBody2D
class_name gioia
var danneggiato = false
const SPEED = 400.0
const ACCEL = 30
const FRIZ = 70
const JUMP_VELOCITY = -700.0
# coyote time di gioia
const coglione_time = 0.15

@onready var anim = $AnimatedSprite2D
# atterra controlla se atterri, terra controlla se prima eri a terra
var atterra := false
var terra := true
# timer
var coglione = 0.0


func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("sinistra", "destra")
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	# quando gioia tocca terra il timer si resetta
	if is_on_floor():
		coglione = coglione_time
	# quando gioia è in aria il timer diminuisce
	else:
		coglione = maxf(coglione - delta, 0.0)
	
	if danneggiato:
		velocity.y = JUMP_VELOCITY / 1.5
		velocity.x = -direction * SPEED

	# Handle jump.
	if Input.is_action_just_pressed("salta") and (is_on_floor() or coglione > 0):
		velocity.y = JUMP_VELOCITY
		anim.play("salta")
		atterra = false
		coglione = 0.0

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.

	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, ACCEL)
		if is_on_floor():
			if not atterra:
				anim.play("cammina")
		else:
			anim.play("salta")
		anim.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, FRIZ)
		if is_on_floor():
			if not atterra:
				anim.play("fermo")
		else:
			anim.play("salta")

	move_and_slide()
	# controlla se sta atterrando per fare l'animazione
	if is_on_floor() and not terra:
		atterra = true
		anim.play("atterra")
	terra = is_on_floor()


func _on_animated_sprite_2d_animation_finished() -> void:
	atterra = false
