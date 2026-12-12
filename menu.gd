extends Node2D
@onready var settings_back: Button = $settings_back

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$settings/HSlider/sigh.text = str($settings/HSlider.value)


func _on_play_pressed() -> void:
	$Camera2D.visible = true
	$Camera2D/VideoStreamPlayer.play()
	await $Camera2D/VideoStreamPlayer.finished
	get_tree().change_scene_to_file("res://node_2d.tscn")
	g.lap = 0


func _on_settings_pressed() -> void:
	if $menu.visible:
		$menu.visible = false
		$settings.visible = true
		$settings_back.text = "Back"
	else:
		$menu.visible = true
		$settings.visible = false
		$settings_back.text = "Settings"


func _on_quit_pressed() -> void:
	get_tree().quit()
