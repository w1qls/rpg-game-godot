extends Control

@onready var credits_sprite = $credits_sprite
@onready var menu = $TextureRect


func _ready():
	credits_sprite.visible = false
	menu.visible = true

func _on_start_pressed() -> void:
	Transition.change_scene("res://scenes/intro.tscn")

func _on_credits_pressed() -> void:
	credits_sprite.visible = true
	menu.visible = false 

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_button_back_pressed() -> void:
	menu.visible = true
	credits_sprite.visible = false
