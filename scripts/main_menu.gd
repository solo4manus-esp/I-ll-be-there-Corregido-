extends Node2D

var settings_active = false

func _ready():
	$Settings.pressed.connect(_on_settings_pressed)

func _on_settings_pressed():
	if settings_active:
		$SettingsPanel.visible = false
		$QuickMatch.visible = true
		$Lobbies.visible = true
		$Settings.text = "Ajustes"
		settings_active = false
	else:
		$SettingsPanel.visible = true
		$QuickMatch.visible = false
		$Lobbies.visible = false
		$Settings.text = "Volver"
		settings_active = true
