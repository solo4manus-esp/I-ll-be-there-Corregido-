extends Node2D

@export var duracion_transicion: float = 1.0
@export var color_transicion: Color = Color.BLACK

var transicion: ColorRect

func _ready() -> void:
	transicion = ColorRect.new()
	transicion.color = color_transicion
	transicion.size = get_viewport().get_visible_rect().size
	transicion.position = Vector2.ZERO
	transicion.z_index = 10
	add_child(transicion)
	
	var tween = create_tween()
	tween.tween_property(transicion, "position:x", transicion.size.x, duracion_transicion)
	tween.tween_callback(_terminar_transicion)

func _terminar_transicion() -> void:
	transicion.queue_free()
