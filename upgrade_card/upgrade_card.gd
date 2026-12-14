extends Control

# 0 = normal upgrade
# 1 = spell selection

@export var upgrade_type:int = 0
@export var upgrade_text:String = "upgrade"
@export var upgrade_index:int = -1
@export var card_index:int = -1


@onready var upgrade_name: Label = $upgrade_name
@onready var background: Sprite2D = $background
@onready var texture_button: TextureButton = $TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	#if(upgrade_type == 0):
		#upgrade_name.text = available_upgrades[upgrade_index]
	
	#elif(upgrade_type == 1):	
		#upgrade_name.text = available_spells[upgrade_index]
	
	
	# por enquanto foco vai para a carta 1 (do meio)
	# no futuro se tiver mais upgrades, terá que fazer conta
	#print(card_index)
	if(card_index == 1):
		texture_button.grab_focus.call_deferred()
	
	texture_button.mouse_entered.connect(texture_button.grab_focus)
	
	
	upgrade_name.text = upgrade_text
	

	if(upgrade_type == 1): # verifica se e spell
		background.frame = upgrade_index + 10
		return
	
	
	var available_backgrounds: Array = [0,1,2,3,4]
	if(upgrade_index in available_backgrounds):
		background.frame = upgrade_index
	else:
		background.frame = 29
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_texture_button_pressed() -> void:
	
	if(upgrade_type == 0):
		match upgrade_index:
			0: # +1 Piercing shot
				Messages.apply_piercing_upgrade.emit(1)
				
			1: # Fire rate %
				Messages.apply_percentage_fire_rate_upgrade.emit(5)
				
			2: #  damage increase
				Messages.apply_percentage_bullet_damage_upgrade.emit(15)
				
			3: #  projectiles increase
				Messages.increase_projectiles_ammount_upgrade.emit(1)
			
			4: #  increase max ammo
				Messages.increase_max_ammo_upgrade.emit(3)
				
	elif(upgrade_type == 1):
		Messages.spell_selected.emit(upgrade_index)
		
	#print("Upgrade selecionado: ", upgrade_text)
	Messages.upgrade_selected.emit()
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	if OS.has_feature("mobile") or OS.has_feature("web_android") or OS.has_feature("web_ios"):
		Input.set_emulate_mouse_from_touch(false)
