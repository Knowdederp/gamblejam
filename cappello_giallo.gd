extends Area2D
@onready var hurtbox: Area2D = $hurt
@onready var squash: AudioStreamPlayer = $squash
var pestato = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_hurt_body_entered(body: Node2D) -> void:
	if body is gioia and not pestato:
		squash.play()
		pestato = true
		for i in range(10): 
			await get_tree().create_timer(0.01).timeout
			global_scale.y -= 0.18
			position.y += 1
		await get_tree().create_timer(0.5).timeout
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is gioia:
		g.vita -= 1
		body.position.y = 0
