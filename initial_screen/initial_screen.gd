extends CanvasLayer

@onready var go_to_title_timer: Timer = $go_to_title_timer

const TITLE_SCREEN = preload("uid://n6g3tqnh0ls0")

@onready var color_rect: ColorRect = $Control/ColorRect
@onready var cover: Sprite2D = $Control/Control/Cover
@onready var initial_screen: CanvasLayer = $"."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	cover.modulate.a = 0.0
	color_rect.modulate.a = 0.0
	var tw := create_tween()
	#var tw2 := create_tween()
	tw.tween_property(color_rect, "modulate:a", 1.0, 1)
	tw.tween_property(cover, "modulate:a", 1.0, 2)
	tw.tween_property(cover, "modulate:a", 0.0, 0.5)
	tw.tween_property(color_rect, "modulate", Color(0.196, 0.196, 0.196, 1.0), 0.5)
	go_to_title_timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_go_to_title_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://title_screen/title_screen.tscn")
