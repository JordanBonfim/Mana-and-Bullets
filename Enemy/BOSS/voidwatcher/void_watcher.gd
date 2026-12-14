extends Enemy


func _ready() -> void:
	original_speed = 150
	base_max_hp = 5000
	hp = base_max_hp
	base_damage_to_player = 1
	base_xp_drop = 20000

	super._ready()

func move_towards_player() -> void:
	if abs(Player.global_position.x - global_position.x) > 5:
		direction = (Player.global_position - global_position).normalized()

	update_facing_direction()

	velocity = direction * speed
	
	for pull_area in pulling_areas:
		direction = (pull_area - global_position).normalized()
		velocity+=direction*50
	move_and_slide()
	
func get_melee_damage() -> int:
	return damage_to_player
	

func die() -> void:
	hurt_box.set_deferred("disabled", true)
	sprite_2d.visible = false

	$death_soundplayer.play()
	Messages.add_xp.emit(xp_drop)
	
	await $death_soundplayer.finished
	Messages.game_ended.emit(1, "You have defeated void-watcher!")
	queue_free()
