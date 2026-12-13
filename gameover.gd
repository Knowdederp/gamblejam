extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$tip.text = g.tip
	$AudioStreamPlayer.play(1.5)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_retry_pressed() -> void:
	get_tree().change_scene_to_file("res://node_2d.tscn")
	g.lap = 0


func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://menu.tscn")
