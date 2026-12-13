extends Area2D

@export var Health_value: int = 25

func _ready():
	return
	
func _on_body_entered(body):
	
	if body.is_in_group("Player"):
		if body.has_method("lagerHealth"):
			body.lagerHealth(Health_value)
			
		queue_free()
