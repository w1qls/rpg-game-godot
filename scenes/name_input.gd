extends CanvasLayer

signal name_submitted(player_name: String)

var player_name: String = ""

func _on_button_pressed() -> void:
	var entered_name = $Panel/LineEdit.text.strip_edges()
	
	if entered_name.is_empty():
		return
		
	player_name = entered_name
	name_submitted.emit(entered_name)
	hide()
