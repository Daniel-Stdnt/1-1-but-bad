extends Area2D

@export var value: int = 1 #how many points

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.name == "Player":
		body.collect_items(value)
		queue_free() #removes the pickup from the scene
