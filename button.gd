extends Button

func _ready():
	var button = Button.new()
	button.text = "Click me"
	button.pressed.connect(_on_pressed)
	add_child(button)

func _on_pressed():
	print("Pressed that shit lol")
