extends Control

func _ready():
	# Conecta o sinal "pressed" do botão à função
	$Button.pressed.connect(_on_button_pressed)

func _on_button_pressed():
	# Carrega a cena do cubo
	get_tree().change_scene_to_file("res://ex0304/Level.tscn")
