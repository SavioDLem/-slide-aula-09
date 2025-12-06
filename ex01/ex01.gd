extends Node2D

# Variável para controlar a cor dinâmica (inicia branca)
var cor_dinamica = Color.WHITE

func _input(event):
	# Detecta clique do botão esquerdo do mouse para mudar a cor
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		# Gera uma cor aleatória
		cor_dinamica = Color(randf(), randf(), randf())
		queue_redraw() # Solicita que a tela seja redesenhada

func _draw():

	# Define 3 pontos e repete o primeiro para fechar o contorno
	var triangulo_pontos = PackedVector2Array([
		Vector2(100, 300), 
		Vector2(250, 50), 
		Vector2(400, 300), 
		Vector2(100, 300)
	])
	draw_polyline(triangulo_pontos, cor_dinamica, 4.0)
	var centro_hex = Vector2(600, 180)
	var raio = 80.0
	var hex_pontos = PackedVector2Array()
	var hex_cores = PackedColorArray()
	
	# Gera os 6 vértices do hexágono
	for i in range(6):
		var angulo = deg_to_rad(i * 60)
		var ponto = centro_hex + Vector2(cos(angulo), sin(angulo)) * raio
		hex_pontos.append(ponto)
		# Adiciona uma cor diferente para cada vértice para criar o gradiente
		hex_cores.append(Color(randf(), randf(), randf())) # Cores fixas ou aleatórias
	
	draw_polygon(hex_pontos, hex_cores)

	var centro_estrela = Vector2(900, 180)
	var estrela_pontos = gerar_estrela(centro_estrela, 40, 90, 5)
	# Desenha preenchida com a cor dinâmica
	draw_colored_polygon(estrela_pontos, cor_dinamica)

# Função auxiliar para calcular vértices de uma estrela
func gerar_estrela(centro: Vector2, raio_interno: float, raio_externo: float, pontas: int) -> PackedVector2Array:
	var pontos = PackedVector2Array()
	var angulo_passo = PI / pontas
	for i in range(pontas * 2):
		var raio = raio_interno if i % 2 != 0 else raio_externo
		var x = centro.x + cos(i * angulo_passo - PI / 2) * raio
		var y = centro.y + sin(i * angulo_passo - PI / 2) * raio
		pontos.append(Vector2(x, y))
	return pontos
