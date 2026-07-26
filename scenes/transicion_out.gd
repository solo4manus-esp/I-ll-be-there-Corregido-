extends Node2D

@export_file("*.tscn") var ruta_escena: String = "res://scenes/loading_screen.tscn"
@export var tiempo_espera: float = 5.0
@export var duracion_transicion: float = 1.0
@export var color_transicion: Color = Color.BLACK
@export var direccion: int = 1

var transicion: ColorRect

func _ready() -> void:
	var timer = get_tree().create_timer(tiempo_espera)
	timer.timeout.connect(_iniciar_transicion)

func _iniciar_transicion() -> void:
	transicion = ColorRect.new()
	transicion.color = color_transicion
	transicion.size = get_viewport().get_visible_rect().size
	
	if direccion == 1:
		transicion.position = Vector2(-transicion.size.x, 0)
	else:
		transicion.position = Vector2(transicion.size.x, 0)
	
	add_child(transicion)
	
	var tween = create_tween()
	tween.tween_property(transicion, "position:x", 0.0, duracion_transicion)
	tween.tween_callback(_cambiar_escena)

func _cambiar_escena() -> void:
	if ruta_escena != "" and ResourceLoader.exists(ruta_escena):
		get_tree().change_scene_to_file(ruta_escena)
	else:
		push_error("Escena no encontrada: ", ruta_escena)
