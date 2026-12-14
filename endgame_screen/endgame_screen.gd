extends CanvasLayer

@onready var back_to_menu_button: Button = $EndGameControl/VBoxContainer/back_to_menu_button
@onready var end_game_text: Label = $EndGameControl/end_game_text

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	Messages.game_ended.connect(game_ended)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func game_ended(code: int, text: String) -> void:
	visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	end_game_text.text = text


func _on_back_to_menu_button_pressed() -> void:
	Messages.game_unpaused.emit()
	get_tree().change_scene_to_file("res://title_screen/title_screen.tscn")
	
