extends Node2D
var fine_strada = 17000
var difficolta_cappello = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(0, fine_strada, 300):
		var caso = randi_range(1, 20)
		if caso >= difficolta_cappello:
			var scena_cappello = preload("res://cappello_giallo.tscn").instantiate()
			scena_cappello.position.x = i
			scena_cappello.position.y = 360
			add_child(scena_cappello)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
