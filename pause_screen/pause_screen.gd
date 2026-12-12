extends CanvasLayer

@onready var resume_button: Button = $Control/VBoxContainer/resume_button
@onready var options_button: Button = $Control/VBoxContainer/options_button
@onready var back_to_menu_button: Button = $Control/VBoxContainer/back_to_menu_button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	Messages.game_paused.connect(game_paused)
	Messages.game_unpaused.connect(game_unpaused)

	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func game_paused() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	resume_button.grab_focus.call_deferred()
	visible = true

func game_unpaused() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	visible = false


func _on_resume_button_pressed() -> void:
	Messages.game_unpaused.emit()
	pass # Replace with function body.


func _on_options_button_pressed() -> void:
	pass # Replace with function body.


func _on_back_to_menu_button_pressed() -> void:
	Messages.game_unpaused.emit()
	get_tree().change_scene_to_file("res://title_screen/title_screen.tscn")
	
