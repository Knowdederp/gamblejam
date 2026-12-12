extends Area2D
@onready var squash: AudioStreamPlayer = $squash
var pestato = false
var superato = false
func _ready() -> void:
	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	if superato:
		g.tip = "never ever leave yellow hats un-squashed"
		get_tree().change_scene_to_file("res://gameover.tscn")

func _on_vision_body_entered(body: Node2D) -> void:
	if body.name == "gioia":
		while not superato and not pestato:
			await get_tree().create_timer(0.01).timeout
			if body.position.x > position.x:
				superato = true



func _on_body_entered(body: Node2D) -> void:
	if body is gioia and not pestato:
		squash.play()
		pestato = true
		for i in range(10): 
			await get_tree().create_timer(0.01).timeout
			global_scale.y -= 0.18
			position.y += 1
		await get_tree().create_timer(0.5).timeout
		queue_free()
