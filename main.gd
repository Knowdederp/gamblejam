extends Node2D
@onready var fine: Node2D = $fine

var difficolta_cappello = 1
var difficolta_slot = 1
var difficolta_proiettile = 20
var distacco_turco = 4000
func _ready() -> void:
	for i in range(0, fine.position.x, 960):
		var scena_pezzo = preload("res://pezzo_corridoio.tscn").instantiate()
		scena_pezzo.position.x = i + 960 / 2
		add_child(scena_pezzo)
		if i > distacco_turco:
			distacco_turco += 4000
			var scena_turco = preload("res://turco.tscn").instantiate()
			scena_turco.position.x = i
			add_child(scena_turco)
	
	
	
	for i in range(0, fine.position.x, 300):
		var caso = randi_range(1, 20)
		if difficolta_cappello >= caso:
			var scena_cappello = preload("res://cappello_giallo.tscn").instantiate()
			scena_cappello.position.x = i
			scena_cappello.position.y = 250
			add_child(scena_cappello)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_slot_prob_timeout() -> void:
	var caso = randi_range(1, 20)
	if difficolta_slot >= caso:
		var scena_slot = preload("res://slot.tscn").instantiate()
		scena_slot.position = Vector2($gioia.position.x + 4500, (round($gioia.position.y / 200) * 200))
		add_child(scena_slot)


func _on_proiettile_prob_timeout() -> void:
	var caso = randi_range(1, 20)
	if difficolta_proiettile >= caso:
		var scena_proiettile = preload("res://proiettile.tscn").instantiate()
		scena_proiettile.position.y = $gioia.position.y - 500
		scena_proiettile.position.x = $gioia.position.x
		add_child(scena_proiettile)
