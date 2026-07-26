extends Sprite2D

@export var duracion: float = 1.2
@export var efecto_resorte: bool = true
@export var rotacion_entrada: float = 45.0  # Grados de rotación al entrar

func _ready() -> void:
	var pos_final = position
	var pos_inicial = Vector2(position.x, get_viewport().get_visible_rect().size.y + 200)
	
	# Configuración inicial
	position = pos_inicial
	rotation = deg_to_rad(rotacion_entrada)
	modulate.a = 0.0  # Empieza invisible
	
	
	var tween = create_tween()
	tween.set_parallel(true)  
	
	
	if efecto_resorte:
		tween.set_ease(Tween.EASE_OUT)
		tween.set_trans(Tween.TRANS_ELASTIC)
	
	
	tween.tween_property(self, "position", pos_final, duracion)
	tween.tween_property(self, "rotation", 0.0, duracion)
	tween.tween_property(self, "modulate:a", 1.0, duracion * 0.6)
