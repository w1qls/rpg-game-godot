extends CanvasLayer
@onready var fade: ColorRect = $Fade

func _ready():
	fade.modulate.a = 0

func change_scene(path: String):
	var tween = create_tween()
	tween.tween_property(fade, "modulate:a", 1.0, 1.0)
	await tween.finished

	get_tree().change_scene_to_file(path)

	await get_tree().process_frame

	var fade_in = create_tween()
	fade_in.tween_property(fade, "modulate:a", 0.0, 1.0)
