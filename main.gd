extends Node2D

var difficolta_cappello = 1
var difficolta_slot = 1
var difficolta_proiettile = 1
var difficolta_miseria = 1
var difficolta_sedia = 1
var distacco_turco = 4000
var carica_sfondo = 0
var conto = 0
@onready var gioia = $gioia
@onready var avviso: AnimatedSprite2D = $gioia/Camera2D/avviso
@onready var miseria: Area2D = $miseria
@onready var sedia: Sprite2D = $Sedia
@onready var freccie: Sprite2D = $"fine/3dRedArrowPng"


func _ready() -> void:
	difficolta_cappello = g.lap*3 + 3
	difficolta_slot = round(g.lap / 1.5)
	difficolta_proiettile = (g.lap+1) * 3
	difficolta_miseria = g.lap * 1.4
	difficolta_sedia = g.lap * 3
	
	$ssedia.wait_time -= difficolta_sedia
	$proiettile_prob.wait_time = 30 - difficolta_proiettile
	$sottofondo.pitch_scale = 1+(g.lap * 0.2)
	$fine.position.x += g.lap * distacco_turco
	g.nodo_fine = $fine.position.x
	
	for i in range(0, g.nodo_fine, 960):
	#	var scena_pezzo = preload("res://pezzo_corridoio.tscn").instantiate()
	#	scena_pezzo.position.x = i + 960 / 2
	#	add_child(scena_pezzo)
		if i > distacco_turco:
			distacco_turco += 4000
			var scena_turco = preload("res://turco.tscn").instantiate()
			scena_turco.position.x = i
			add_child(scena_turco)
	
	for i in range(0, g.nodo_fine, 300):
		var caso = randi_range(1, 20)
		if difficolta_cappello >= caso:
			var scena_cappello = preload("res://cappello_giallo.tscn").instantiate()
			scena_cappello.position.x = i
			scena_cappello.position.y = 250
			add_child(scena_cappello)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if gioia.position.x + 2000 > carica_sfondo:
		carica_sfondo += 960
		var scena_pezzo = preload("res://pezzo_corridoio.tscn").instantiate()
		scena_pezzo.position.x = carica_sfondo - 960/2
		add_child(scena_pezzo)
	
	sedia.position.x = gioia.position.x
	miseria.position.x += difficolta_miseria * delta *120
	if Input.is_action_just_pressed("sinistra"):
		miseria.position.x -= 300
	
	if gioia.position.x > g.nodo_fine + 400 and gioia.position.y < -50:
		get_tree().change_scene_to_file("res://vittoria.tscn")
	
	freccie.position.y += sin(conto / 100) * 5
	conto += 1


func _on_slot_prob_timeout() -> void:
	var caso = randi_range(1, 20)
	if difficolta_slot >= caso:
		var scena_slot = preload("res://slot.tscn").instantiate()
		scena_slot.position = Vector2(gioia.position.x + 4500, (round(gioia.position.y / 200) * 200))
		add_child(scena_slot)


func _on_proiettile_prob_timeout() -> void:
		var scena_proiettile = preload("res://proiettile.tscn").instantiate()
		scena_proiettile.position.y = gioia.position.y - 7000
		scena_proiettile.position.x = gioia.position.x + 1500
		add_child(scena_proiettile)
		avviso.visible = true
		avviso.play("default")
		await get_tree().create_timer(1).timeout
		avviso.stop()
		avviso.visible = false


func _on_cattivo_body_entered(body: Node2D) -> void:
	if body.name == "gioia":
		g.tip = "just spam left brooo"
		get_tree().change_scene_to_file("res://gameover.tscn")


func _on_ssedia_timeout() -> void:
	$sssedia.play()
	if sedia.global_position.y > 0:
		for i in range(360):
			await get_tree().create_timer(0.001).timeout
			sedia.global_position.y -= 6
	else:
		for i in range(360):
			await get_tree().create_timer(0.001).timeout
			sedia.global_position.y += 6
