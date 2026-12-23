extends Control
 
@onready var button: Button = $Button
@onready var message: Label = $Message

func _ready() -> void:
	button.pressed.connect(_on_button_pressed)

func _on_button_pressed() -> void:
	message.text = "Gotcha kinky motherfucker"
