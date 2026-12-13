extends Node

const LEVELS = [
	
	"res://scenes/levels/first-level.tscn",
	
	"res://scenes/levels/2nd-level.tscn",
		
	"res://scenes/levels/3rd_level.tscn",
	
	"res://scenes/levels/4th_level.tscn",
	
	"res://scenes/levels/5th_level.tscn",
	
	"res://scenes/levels/6th_level.tscn", 
	
	"res://scenes/levels/victory_map.tscn",

]

var current_index: int = 0

@onready var world: Node = $World
@onready var player: Player = $Player
@onready var enemy: Enemy = $Enemy
var enemy_scene = preload("res://scenes/entities/enemy.tscn")
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	load_level(current_index)
	
func reset() -> void: 
	await get_tree().create_timer(1.0).timeout
	enemy.queue_free()
	
	load_level(current_index)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func respawn() -> void:
	await get_tree().create_timer(0.5).timeout
	load_level(current_index)


func load_level(index: int) -> void:
	
	print(Time.get_ticks_msec(), " load_level(", index, ")")
	for child in world.get_children():
		child.queue_free()

	current_index = index
	var level: Node = load(LEVELS[index]).instantiate()
	world.add_child(level)
	
	
	
	var spawn = level.get_node_or_null("PlayerSpawn")
	print("spawn found: ", spawn != null)
	if spawn:
		player.global_position = spawn.global_position
		player.velocity = Vector2.ZERO
	
	var enemy_spawn = level.get_node_or_null("EnemySpawn")
	print("spawn found: ", enemy_spawn != null)
	if enemy_spawn:
		enemy.queue_free()
		enemy = enemy_scene.instantiate()
		add_child(enemy)
		enemy.global_position = enemy_spawn.global_position
		enemy.velocity = Vector2.ZERO
	 	
	var exit = level.get_node_or_null("Exit")
	print("player at: ", player.global_position)
	if exit:
		print("exit at: ", exit.global_position)
	
	if level.has_signal("level_completed"):
		level.level_completed.connect(_on_level_completed)
	else:
		push_warning("Level has no level_completed signal: " + LEVELS[index])
	


func _on_level_completed() -> void:
	if current_index + 1 < LEVELS.size():
		await get_tree().create_timer(1.0).timeout
		load_level(current_index + 1)
		
