extends CharacterBody2D
var vita_turco = 3.0
var fermo = false
@onready var muro: StaticBody2D = $muro

func _ready() -> void:
	muro.position.x = position.x + 200

func _on_vision_body_entered(body: Node2D) -> void:
	if body.name == "gioia":
		$voce.play()
		while true:
			await get_tree().create_timer(0.05).timeout
			if not fermo:
				self.position.x = move_toward(self.position.x, body.global_position.x, 15 / vita_turco)
				self.position.y = move_toward(self.position.y, body.global_position.y+100, 5)



func _on_hurt_body_entered(body: Node2D) -> void:
	if body.name == "gioia":
		body.velocity = Vector2(0, -500)
		modulate -= Color(0.0, 0.3, 0.3, 0.0)
		fermo = true
		vita_turco -= 1
		await get_tree().create_timer(2).timeout
		fermo = false

func _physics_process(delta: float) -> void:
	if not vita_turco:
		$booom.visible = true
		$booom.play()
		await get_tree().create_timer(0.4).timeout
		#### bang
		queue_free()

func _on_hit_body_entered(body: Node2D) -> void:
	if body.name == "gioia":
		g.tip = "jump on that dude's head or he turns you into kebab"
		get_tree().change_scene_to_file("res://gameover.tscn")
