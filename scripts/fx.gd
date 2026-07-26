extends Sprite2D

func _ready() -> void:
	material = ShaderMaterial.new()
	material.shader = load("res://shaders/crt.gdshader")
