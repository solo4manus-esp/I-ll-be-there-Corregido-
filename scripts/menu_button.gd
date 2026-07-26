extends MenuButton

func _ready():
	get_popup().id_pressed.connect(_on_select)

func _on_select(id):
	text = get_popup().get_item_text(id)
