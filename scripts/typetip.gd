extends Label

@export var textos: Array[String] = [
	"You can also vault with 'space'",
	"Placeholder 2",
	"Placeholder 3",
	"Placeholder 4",
	"Placeholder 5",
	"Placeholder 6",
	"Placeholder 7",
	"Placeholder 8",
	"Placeholder 9",
	"Placeholder 10",
	"Placeholder 11",
	"Placeholder 12",
	"Placeholder 13",
	"Placeholder 14",
	"Placeholder 15",
	"Placeholder 16",
	"Placeholder 17",
	"Placeholder 18",
	"Placeholder 19",
	"Placeholder 20"
]

@export var velocidad_typing: float = 0.05

var texto_completo: String = ""
var indice: int = 0

func _ready() -> void:
	texto_completo = textos[randi() % textos.size()]
	text = ""
	_typing_effect()

func _typing_effect() -> void:
	if indice < texto_completo.length():
		text += texto_completo[indice]
		indice += 1
		get_tree().create_timer(velocidad_typing).timeout.connect(_typing_effect)
