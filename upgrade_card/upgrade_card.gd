extends Control

# 0 = normal upgrade
# 1 = spell selection

@export var upgrade_type:int = 0
@export var upgrade_text:String = "upgrade"

@export var upgrade_index:int = -1
@onready var upgrade_name: Label = $upgrade_name
@onready var background: Sprite2D = $background


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	#if(upgrade_type == 0):
		#upgrade_name.text = available_upgrades[upgrade_index]
	
	#elif(upgrade_type == 1):	
		#upgrade_name.text = available_spells[upgrade_index]
	
	
	
	upgrade_name.text = upgrade_text
	
	# no momento não temo sprite sheet de spells
	# então ficaria com o icone errado	
	if(upgrade_type == 1): # verifica se e spell
		background.frame = 29
		return
	
	
	var available_backgrounds: Array = [0,1,2]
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
				Messages.apply_percentage_fire_rate_upgrade.emit(10)
				
			2: #  damage increase
				Messages.apply_percentage_bullet_damage_upgrade.emit(30)
				
			3: #  projectiles increase
				Messages.increase_projectiles_ammount_upgrade.emit(1)
				
	elif(upgrade_type == 1):
		Messages.spell_selected.emit(upgrade_index)
		
	print("Upgrade selecionado: ", upgrade_text)
	Messages.upgrade_selected.emit()
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

	pass # Replace with function body.
