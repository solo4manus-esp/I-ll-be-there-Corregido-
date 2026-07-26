extends Node2D

@export var escala_extra: float = 1.3
@export var separacion: float = 250.0
@export var velocidad: float = 10.0
@export var flote_amplitud: float = 5.0
@export var flote_velocidad: float = 1.5
@export var giro_amplitud: float = 2.0
@export var giro_velocidad: float = 1.2

var indice_actual: int = 0
var indice_anterior: int = -1
var contenedor: Node2D
var contenedor_imagenes: Node2D
var sprites: Array = []
var imagenes: Array = []
var posiciones_iniciales: Array = []
var escalas_iniciales: Array = []
var posiciones_objetivo: Array = []
var escalas_objetivo: Array = []
var alphas_objetivo: Array = []
var escalas_originales_imagenes: Array = []
var posiciones_base_imagenes: Array = []
var tiempo_flote: float = 0.0

func _ready():
	contenedor = get_node_or_null("ContenedorOpciones")
	if not contenedor:
		push_error("No hay nodo ContenedorOpciones")
		return
	
	contenedor_imagenes = get_node_or_null("ContenedorImagenes")
	if not contenedor_imagenes:
		push_error("No hay nodo ContenedorImagenes")
		return
	
	for hijo in contenedor.get_children():
		if hijo is Sprite2D:
			sprites.append(hijo)
	
	for hijo in contenedor_imagenes.get_children():
		if hijo is Sprite2D:
			imagenes.append(hijo)
	
	if sprites.size() == 0:
		push_error("No hay sprites en ContenedorOpciones")
		return
	
	if imagenes.size() == 0:
		push_error("No hay sprites en ContenedorImagenes")
		return
	
	var cantidad = sprites.size()
	posiciones_iniciales.resize(cantidad)
	escalas_iniciales.resize(cantidad)
	
	for i in range(cantidad):
		posiciones_iniciales[i] = sprites[i].position
		escalas_iniciales[i] = sprites[i].scale.x
	
	posiciones_objetivo.resize(cantidad)
	escalas_objetivo.resize(cantidad)
	alphas_objetivo.resize(cantidad)
	
	escalas_originales_imagenes.resize(imagenes.size())
	posiciones_base_imagenes.resize(imagenes.size())
	
	for i in range(imagenes.size()):
		escalas_originales_imagenes[i] = imagenes[i].scale
		posiciones_base_imagenes[i] = imagenes[i].position
		imagenes[i].visible = false
		imagenes[i].scale = Vector2.ONE * 0.1
		imagenes[i].rotation = 0.0
	
	actualizar_objetivos()
	cambiar_imagen(0)

func actualizar_objetivos():
	var cantidad = sprites.size()
	
	for i in range(cantidad):
		var desplazamiento = (i - indice_actual) * separacion
		posiciones_objetivo[i] = posiciones_iniciales[i] + Vector2(0, desplazamiento)
		
		if i == indice_actual:
			escalas_objetivo[i] = escalas_iniciales[i] * escala_extra
			alphas_objetivo[i] = 1.0
		else:
			escalas_objetivo[i] = escalas_iniciales[i]
			alphas_objetivo[i] = 0.6

func cambiar_imagen(indice: int):
	if indice_anterior == indice:
		return
	
	if indice_anterior >= 0 and indice_anterior < imagenes.size():
		imagenes[indice_anterior].visible = false
		imagenes[indice_anterior].rotation = 0.0
	
	if indice >= 0 and indice < imagenes.size():
		var escala_original = escalas_originales_imagenes[indice]
		var pos_base = posiciones_base_imagenes[indice]
		
		imagenes[indice].visible = true
		imagenes[indice].scale = Vector2.ONE * 0.1
		imagenes[indice].rotation = 0.0
		imagenes[indice].position = pos_base
		
		var tween = create_tween()
		tween.tween_property(imagenes[indice], "scale", escala_original, 0.3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	
	indice_anterior = indice

func navegar(direccion: int):
	var nuevo_indice = indice_actual + direccion
	
	if nuevo_indice < 0 or nuevo_indice >= sprites.size():
		return
	
	indice_actual = nuevo_indice
	actualizar_objetivos()
	cambiar_imagen(indice_actual)

func _process(delta):
	if Input.is_action_just_pressed("ui_up"):
		navegar(-1)
	if Input.is_action_just_pressed("ui_down"):
		navegar(1)
	
	tiempo_flote += delta
	
	if sprites.size() == 0:
		return
	
	var factor = 1.0 - exp(-velocidad * delta)
	
	for i in range(sprites.size()):
		var sprite = sprites[i]
		
		sprite.position = sprite.position.lerp(posiciones_objetivo[i], factor)
		
		var escala_actual = sprite.scale.x
		var nueva_escala = lerp(escala_actual, escalas_objetivo[i], factor)
		sprite.scale = Vector2.ONE * nueva_escala
		
		var alpha_actual = sprite.modulate.a
		var nuevo_alpha = lerp(alpha_actual, alphas_objetivo[i], factor)
		sprite.modulate.a = nuevo_alpha
		
		if i == indice_actual:
			sprite.modulate = Color(1, 1, 1, sprite.modulate.a)
		else:
			sprite.modulate = Color(0.6, 0.6, 0.6, sprite.modulate.a)
	
	for i in range(imagenes.size()):
		if imagenes[i].visible:
			var pos_base = posiciones_base_imagenes[i]
			var offset_y = sin(tiempo_flote * flote_velocidad + i) * flote_amplitud
			imagenes[i].position.y = pos_base.y + offset_y
			
			var rotacion = sin(tiempo_flote * giro_velocidad + i * 0.5) * deg_to_rad(giro_amplitud)
			imagenes[i].rotation = rotacion

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP and event.pressed:
			navegar(-1)
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN and event.pressed:
			navegar(1)
	
	if event is InputEventKey:
		if event.keycode == KEY_W and event.pressed:
			navegar(-1)
		if event.keycode == KEY_S and event.pressed:
			navegar(1)
		
		if event.keycode == KEY_ENTER and event.pressed:
			pass
		
		if event.keycode == KEY_SPACE and event.pressed:
			seleccionar()

func seleccionar():
	print("Seleccionado: ", sprites[indice_actual].name)
	
	match indice_actual:
		0:
			print("QuickMatch")
		1:
			print("Info")
		2:
			print("Lobbies")
		3:
			print("Settings")
