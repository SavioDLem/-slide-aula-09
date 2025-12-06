extends SpotLight3D

func _ready():
	spot_angle = 45.0
	light_energy = 3.0

func _input(event):
	# Mudar cor da luz ao clicar 
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		light_color = Color(randf(), randf(), randf())
