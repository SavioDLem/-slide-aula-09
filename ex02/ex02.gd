extends Node2D

# Variáveis exportadas para arrastar as imagens no Inspector
@export var textura_padrao_1: Texture2D
@export var textura_padrao_2: Texture2D

# Variáveis de controle de repetição
var tiles_x = 6
var tiles_y = 4
var textura_atual: Texture2D

func _ready():
	# Define a textura inicial (se houver alguma carregada)
	textura_atual = textura_padrao_1

func _input(event):
	# Troca de texturas com as teclas 1 e 2
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_1:
			textura_atual = textura_padrao_1
			queue_redraw()
		elif event.keycode == KEY_2:
			textura_atual = textura_padrao_2
			queue_redraw()

func _draw():
	# Verifica se existe uma textura para desenhar
	if textura_atual:
		var tamanho_tile = textura_atual.get_size()
		var origem = Vector2(100, 100) # Posição inicial do desenho na tela
		
		# Criar a grade
		for x in range(tiles_x):
			for y in range(tiles_y):
				# Calcula a posição de cada "azulejo" (tile)
				var pos_x = origem.x + (x * tamanho_tile.x)
				var pos_y = origem.y + (y * tamanho_tile.y)
				var retangulo_destino = Rect2(Vector2(pos_x, pos_y), tamanho_tile)
				
				# Desenha a textura na posição calculada
				
				draw_texture_rect(textura_atual, retangulo_destino, false, Color.WHITE)
	else:
		print("Nenhuma textura carregada! Arraste imagens para o Inspector.")
