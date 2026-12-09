extends Area2D

@onready var timer: Timer = $Timer

func _ready() -> void:
	set_deferred("monitoring", false)
	await get_tree().create_timer(1.0).timeout
	monitoring = true

func _on_body_entered(body: Node2D):
	if body is Player:
		set_deferred("monitoring", false)
		print("you dieded")
		timer.start()

func _on_timer_timeout():
	get_tree().current_scene.respawn()
