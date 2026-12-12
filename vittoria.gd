extends Node2D
@onready var lap_fatti: RichTextLabel = $LAP_FATTI


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	lap_fatti.text = "GLORIOUS VICTORY ON LAP " + str(g.lap)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://menu.tscn")

func _on_retry_pressed() -> void:
	get_tree().change_scene_to_file("res://node_2d.tscn")
