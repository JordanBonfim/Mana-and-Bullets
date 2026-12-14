extends Node2D

@export var target : Node2D
@onready var timer: Timer = $Timer

# Enemies scenes
@export var cyan_slime: PackedScene
@export var ultra_mage: PackedScene
@export var void_watcher: PackedScene


#region DIFICULTY CONFIG

@export var wave_number : int = 1
@export var max_wave_budget : int = 10
@export var current_wave_budget : int = max_wave_budget
@export var skip_wave : bool = false

@export var boss_wave_number: int = 20


var enemies: Array[String] = ["slime", "mage"]
var enemies_cost: Array[int] = [1, 2]

#endregion 

var random_num_generator = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
#func _unhandled_input(event):
	#if event is InputEventKey and event.pressed:
		#if event.keycode == KEY_2:
		#	#print("timout:", timer.wait_time)
		#	timer.wait_time-=0.2
		#elif event.keycode == KEY_3:
		#	#print("timout:", timer.wait_time)
		#	timer.wait_time+=0.2
		#
		#elif event.keycode == KEY_5:
		#	#print("timer paused:", timer.paused)
		#	timer.paused = true	
		#elif event.keycode == KEY_6:
		#	#print("timer paused:", timer.paused)
		#	timer.paused = false	
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
#	pass

func spawn_enemy(enemy_index: int) -> void:
	var enemy = cyan_slime.instantiate()
	#print("trying to spawn index: ",enemy_index)
	match enemy_index:
		0:
			enemy = cyan_slime.instantiate()
		1:
			enemy = ultra_mage.instantiate()
		
		5: 
			enemy = void_watcher.instantiate()
		
	enemy.Player = target
	enemy.wave_number = wave_number+1
	add_child(enemy)
	
	
func select_enemy_to_spawn(budget := 0) -> void:
	var enemy_index = random_num_generator.randi_range(0, enemies.size()-1)
	while budget < enemies_cost[enemy_index]:
		enemy_index = random_num_generator.randi_range(0, enemies.size()-1)
	if(wave_number< boss_wave_number):
		current_wave_budget -= enemies_cost[enemy_index]
	spawn_enemy(enemy_index)

func _on_timer_timeout() -> void:
	if(current_wave_budget < 1 and wave_number < boss_wave_number):
		## Clear wave to go to the next one
		if(get_children().size()<2 or skip_wave):
			wave_number+=1
			max_wave_budget += 5
			current_wave_budget = max_wave_budget
			Messages.increase_wave.emit(1)
			timer.wait_time = max(0.2, timer.wait_time * 0.9)
			if(wave_number == boss_wave_number):
				max_wave_budget = 100
				current_wave_budget = 100
				spawn_enemy(5)
	else:
		select_enemy_to_spawn(current_wave_budget)
