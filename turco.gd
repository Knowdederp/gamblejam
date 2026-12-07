extends CharacterBody2D
var vita_turco = 3.0
var fermo = false

func _on_vision_body_entered(body: Node2D) -> void:
	if body.name == "gioia":
		while true:
			await get_tree().create_timer(0.05).timeout
			if not fermo:
				self.position.x = move_toward(self.position.x, body.global_position.x, 20 / vita_turco)
				self.position.y = move_toward(self.position.y, body.global_position.y+200, 10 / vita_turco)


func _on_hurt_body_entered(body: Node2D) -> void:
	if body.name == "gioia":
		body.velocity = Vector2(0, -500)
		modulate -= Color(0.0, 0.157, 0.157, 0.0)
		fermo = true
		vita_turco -= 1
		await get_tree().create_timer(0.5).timeout
		fermo = false
		if not vita_turco:
			await get_tree().create_timer(1).timeout
			#### boom
			#### bang
			queue_free()
