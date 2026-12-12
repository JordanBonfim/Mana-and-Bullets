extends CanvasLayer

@onready var go_to_title_timer: Timer = $go_to_title_timer

const TITLE_SCREEN = preload("uid://n6g3tqnh0ls0")

@onready var cover: Sprite2D = $Control/Control/Cover

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	go_to_title_timer.start()
		
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_go_to_title_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://title_screen/title_screen.tscn")
