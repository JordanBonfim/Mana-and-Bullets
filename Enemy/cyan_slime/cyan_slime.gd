extends Enemy


func _ready() -> void:
	
	base_max_hp = 10
	hp = base_max_hp
	base_damage_to_player = 1
	base_xp_drop = 20

	super._ready()

func get_melee_damage() -> int:
	return damage_to_player
	
func die() -> void:
	hurt_box.set_deferred("disabled", true)
	sprite_2d.visible = false

	$death_soundplayer.play()
	Messages.add_xp.emit(xp_drop)

	await $death_soundplayer.finished
	queue_free()
