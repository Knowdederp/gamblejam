extends AnimatedSprite2D

@export var vel_x := 150.0
@export var vel_y := 100.0
@export var bordo := 50.0

var dvd := ["gioia", "turco", "slot", "cappello"]
var indice := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play(dvd[indice])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += vel_x * delta
	position.y += vel_y * delta

	var larg = get_viewport_rect().size.x
	var alt = get_viewport_rect().size.y
	var boing := false

	if position.x < bordo and vel_x < 0:
		vel_x = -vel_x
		boing = true
	elif position.x > larg - bordo and vel_x > 0:
		vel_x = -vel_x
		boing = true
		
	if position.y < bordo and vel_y < 0:
		vel_y = -vel_y
		boing = true
		
	elif position.y > alt - bordo and vel_y > 0:
		vel_y = -vel_y
		boing = true
		
	if boing:
		cambia()
		
func cambia():
	indice = (indice + 1) % dvd.size()
	play(dvd[indice])
