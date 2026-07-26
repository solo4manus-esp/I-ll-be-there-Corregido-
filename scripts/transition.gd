extends ColorRect

@export var duracion_cierre: float = 0.2
@export var duracion_apertura: float = 1.0
@export var color_circulo: Color = Color(0.95, 0.85, 0.7)
@export var siguiente_escena: String = ""

var estado: String = "cerrando"

func _ready() -> void:
	color = Color.TRANSPARENT
	material = ShaderMaterial.new()
	material.shader = _crear_shader_iris()
	material.set_shader_parameter("progress", 0.0)
	material.set_shader_parameter("circle_color", color_circulo)
	_cerrar_escena()

func _cerrar_escena() -> void:
	estado = "cerrando"
	var tween = create_tween()
	tween.tween_method(_update_progress, 0.0, 1.0, duracion_cierre)
	tween.tween_callback(_cambiar_escena)

func _cambiar_escena() -> void:
	if siguiente_escena != "":
		get_tree().change_scene_to_file(siguiente_escena)

func _abrir_escena() -> void:
	estado = "abriendo"
	var tween = create_tween()
	tween.tween_method(_update_progress, 1.0, 0.0, duracion_apertura)
	tween.tween_callback(queue_free)

func _update_progress(val: float) -> void:
	material.set_shader_parameter("progress", val)

func _crear_shader_iris() -> Shader:
	var shader = Shader.new()
	shader.set_code("""
shader_type canvas_item;

uniform float progress;
uniform vec4 circle_color;

void fragment() {
	vec2 uv = UV - 0.5;
	float dist = length(uv);
	float max_dist = 0.707;
	
	float size = progress * max_dist;
	
	float circle = 1.0 - smoothstep(size - 0.02, size, dist);
	float outline = smoothstep(size - 0.03, size - 0.02, dist) * 0.3;
	
	vec4 final_color = mix(vec4(0.0, 0.0, 0.0, 1.0), vec4(0.0, 0.0, 0.0, 0.0), circle);
	final_color += outline * vec4(1.0);
	
	COLOR = final_color;
}
""")
	return shader

func _on_nueva_escena_ready() -> void:
	_abrir_escena()
