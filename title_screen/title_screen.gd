extends CanvasLayer


# Menus
@onready var main_menu: VBoxContainer = %MainMenu
@onready var settings_menu: VBoxContainer = %SettingsMenu
@onready var credit_menu_control: Control = $Control/CreditMenuControl

# Buttons
#Main menu
@onready var play_button: Button = %PlayButton
@onready var settings_button: Button = %SettingsButton
@onready var machine_pistol_select: Button = $HBoxContainer/machine_pistol_select
@onready var shotgun_select: Button = $HBoxContainer/shotgun_select
@onready var credits_button: Button = $Control/MainMenu/CreditsButton
@onready var fullscreen_button: Button = $Control/MainMenu/Fullscreen_button

#Weapons menu
@onready var weapons_menu: HBoxContainer = $WeaponsMenu
@onready var weapon_selected_sprite: AnimatedSprite2D = $weapon_selected_sprite

#Settings menu
@onready var back_to_main_menu_button: Button = %BackToMainMenuButton
@onready var apply_settings_button: Button = %ApplySettingsButton
@onready var resolution_options: OptionButton = %ResolutionOptions
@onready var window_mode_options: OptionButton = %WindowModeOptions
@onready var resolution_label: Label = $Control/SettingsMenu/Hbox2/resolution_label
@onready var window_mode_label: Label = $Control/SettingsMenu/Hbox/window_mode_label


#Credits menu
@onready var back_to_main_menu_button2: Button = %BackToMainMenuButton2




var current_window_mode = "windowed"

var resolutions: Array[Vector2i] = [
	Vector2i(1280, 720),
	Vector2i(1366, 768),
	Vector2i(1600, 900),
	Vector2i(1920, 1080),
	Vector2i(2560, 1440),
	Vector2i(3840, 2160)
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var player_weapon = Messages.get_player_weapon()
	match player_weapon:
		0:
			weapon_selected_sprite.play("reload_shotgun")
			weapon_selected_sprite.scale = Vector2(8.0, 8.0)
		1: #machine pistol
			weapon_selected_sprite.play("reload_machine")
			weapon_selected_sprite.scale = Vector2(5.0, 5.0)
			
	for resolution in resolutions:
		resolution_options.add_item(
			str(resolution.x) + "x" + str(resolution.y)
		)
	
	if (OS.has_feature("mobile") or OS.has_feature("web_android") or OS.has_feature("web_ios")):
		resolution_options.visible = false
		window_mode_options.visible = false
		resolution_label.visible = false
		window_mode_label.visible = false
		fullscreen_button.visible = true
		main_menu.scale*=2
		
	window_mode_options.add_item("Windowed")
	window_mode_options.add_item("Fullscreen")
	window_mode_options.add_item("Borderless Window")
	window_mode_options.add_item("Borderless Fullscreen")

	
	show_main_menu()
	play_button.pressed.connect(switch_to_play_scene)
	settings_button.pressed.connect(show_settings_menu)
	credits_button.pressed.connect(show_credits_menu)
	
	back_to_main_menu_button.pressed.connect(show_main_menu)
	back_to_main_menu_button2.pressed.connect(show_main_menu)
	
	window_mode_options.item_selected.connect(change_window_mode)
	resolution_options.item_selected.connect(change_window_resolution)
	
	# MUDAR NO FUTURO PARA PEGAR DAS CONFIGURAÇÕES SALVAS DO USUÁRIO
	resolution_options.select(3)
	window_mode_options.select(1)
	
	if(window_mode_options.selected == 1):
		resolution_options.disabled = true
	#change_window_mode(1)
	
func change_window_mode(index:int) -> void:
	match window_mode_options.selected:
		0: # Windowed
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, false)
			resolution_options.disabled = false
		1: # Fullscreen
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
			DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, false)
			resolution_options.disabled = true
			
		2: # Borderless window
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, true)
			resolution_options.disabled = false
		
		2: # Borderless fullscreen
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
			DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, false)
			resolution_options.disabled = true
			
			
func change_window_resolution(index:int) -> void:
	var selected_index = resolution_options.selected
	var resolution = resolutions[selected_index]
	#print("changing resolution to:", resolution)
	DisplayServer.window_set_size(resolution)
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func switch_to_play_scene() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	get_tree().change_scene_to_file("res://levels/level1.tscn")
	
func show_settings_menu() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	weapons_menu.visible = false
	
	main_menu.visible = false
	settings_menu.visible = true
	credit_menu_control.visible = false
	back_to_main_menu_button.grab_focus()
	
func show_main_menu() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	weapons_menu.visible = true
	
	main_menu.visible = true
	settings_menu.visible = false
	credit_menu_control.visible = false
	play_button.grab_focus()

func show_credits_menu() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	weapons_menu.visible = false
	main_menu.visible = false
	settings_menu.visible = false
	settings_menu.visible = false
	credit_menu_control.visible = true
	back_to_main_menu_button2.grab_focus()
	

func _on_exit_game_button_pressed() -> void:
	get_tree().quit()


func _on_machine_pistol_select_pressed() -> void:
	if(Messages.get_player_weapon() != 1):
		Messages.set_player_weapon(1)
		weapon_selected_sprite.play("reload_machine")
		weapon_selected_sprite.scale = Vector2(5.0, 5.0)


func _on_shotgun_select_pressed() -> void:
	if(Messages.get_player_weapon() != 0):
		Messages.set_player_weapon(0)
		weapon_selected_sprite.play("reload_shotgun")
		
		#player_weapon = Messages.get_player_weapon()
		weapon_selected_sprite.scale = Vector2(8.0, 8.0)
		


func _on_fullscreen_button_pressed() -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, false)
