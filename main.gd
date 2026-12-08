extends Node2D
var fine_strada = 17000
var difficolta_cappello = 1
var difficolta_slot = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(0, fine_strada, 300):
		var caso = randi_range(1, 20)
		if difficolta_cappello >= caso:
			var scena_cappello = preload("res://cappello_giallo.tscn").instantiate()
			scena_cappello.position.x = i
			scena_cappello.position.y = 360
			add_child(scena_cappello)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_slot_prob_timeout() -> void:
	var caso = randi_range(1, 20)
	if difficolta_slot >= caso:
		var scena_slot = preload("res://slot.tscn").instantiate()
		scena_slot.position = Vector2($gioia.position.x + 4500, (round($gioia.position.y / 200) * 200) - 100)
		add_child(scena_slot)
