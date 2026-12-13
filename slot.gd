extends Area2D
var vel = 5
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		position.x -= vel * delta * 120

func _on_body_entered(body: Node2D) -> void:
	if body.name == "gioia":
		g.tip = "you better RAISE the STAKES and stay airborne!! didja get it? raise? likE poke?r?? its a gambling jok.e"
		get_tree().change_scene_to_file("res://gameover.tscn")
