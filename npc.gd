extends Node2D

var player_name: String = ""
@onready var name_input = get_node("/root/Node2D/NameInput")

@export var dialogue_resource: DialogueResource
@export var dialogue_start: String = "start"

var player_nearby: bool = false
var dialogue_active: bool = false

@onready var prompt: Label = $Label

func _ready():
	prompt.text = "press E to talk"
	prompt.visible = false

func _on_area_2d_body_entered(body: Node2D):
	if body.is_in_group("player"):
		player_nearby = true

		if not dialogue_active:
			prompt.visible = true

func _on_area_2d_body_exited(body: Node2D):
	if body.is_in_group("player"):
		player_nearby = false
		prompt.visible = false

func _process(_delta):
	if player_nearby and not dialogue_active:
		if Input.is_action_just_pressed("interact"):
			start_dialogue()

func ask_player_name():
	name_input.show()
	await name_input.name_submitted
	player_name = name_input.player_name
	return player_name


func start_dialogue():
	if dialogue_resource == null:
		print("ERROR: No dialogue resource assigned!")
		return

	dialogue_active = true
	prompt.visible = false

	DialogueManager.show_dialogue_balloon(
		dialogue_resource,
		dialogue_start,
		[self]
)

	await DialogueManager.dialogue_ended

	dialogue_active = false
	prompt.visible = player_nearby
