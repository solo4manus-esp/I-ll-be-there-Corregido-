extends Sprite2D

@export var velocidad_rotacion: float = 50.0  

func _process(delta: float) -> void:
	rotation += deg_to_rad(velocidad_rotacion * delta)
