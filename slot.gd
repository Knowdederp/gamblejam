extends Area2D
var verso : String
var vel = 10
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if randi() % 2:
		verso = "destra"
	else:
		verso = "sinistra"
	position.y = 300


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if verso == "destra":
		position.x += vel
	else:
		position.x -= vel


func _on_body_entered(body: Node2D) -> void:
	if body.name == "gioia":
		get_tree().change_scene_to_file("res://gameover.tscn")
