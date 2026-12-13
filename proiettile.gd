extends Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y += 10 * delta * 120


func _on_body_entered(body: Node2D) -> void:
	if body.name == "gioia":
		g.tip = "DANGER !!! DANGER !!! A GIANT BULLET IS FALLING AT YOUR RIGHT"
		get_tree().change_scene_to_file("res://gameover.tscn")
