extends CanvasLayer
#ao ma se ti ho detto che cè un nodo fatto apposta per questo
#usalo, che cazzo metti 11 quadrati? 😂😂😂
#era per l'aura ok 🤫🤫🤫
@onready var gioiapos = get_node("../gioia")
@onready var barra = $progresso/ProgressBar
var inizio = 0.0
var margine = 10.0
const distanza_fine_portalap2 = 1350
var inizio_x = 0.0
var inizio_y = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	inizio_x = gioiapos.position.x
	inizio_y = gioiapos.position.y
	inizio = inizio_x


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var fine = inizio + g.nodo_fine + margine 
	if gioiapos.position.x >= fine + distanza_fine_portalap2 and gioiapos.position.y < 0:
		g.lap += 1
		inizio = fine
		colore_barra()
		gioiapos.position.x = inizio_x
		gioiapos.position.y = inizio_y
		get_tree().change_scene_to_file("res://node_2d.tscn")
		inizio = inizio_x
		
	var progresso = 1.0 + ((gioiapos.position.x - inizio) / g.nodo_fine) * 9.0
	barra.value = clamp(round(progresso), 1, 10)


func colore_barra():
	var fill = barra.get_theme_stylebox("fill") as StyleBoxFlat
	var sfondo = barra.get_theme_stylebox("background") as StyleBoxFlat
	var colore = fill.bg_color
	sfondo.bg_color = colore
	
	colore.h = fposmod(colore.h + 10.0 / 360.0, 1.0)
	fill.bg_color = colore
	
	barra.value = 1
