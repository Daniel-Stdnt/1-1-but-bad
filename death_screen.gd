extends CanvasLayer

@onready var button = $Button
@onready var panel = $Panel
@onready var player = get_parent().get_node("Player")

#show victory screen and disable player movement
func show_defeat():
	#SHOW IT!! SHOW EVERYTHING YOU HAVE!!!
	panel.visible = true
	button.visible = true
	visible = true
	#oh yeah dissable the player too
	if player:
		player.can_move = false
	
	button.pressed.connect(_on_button_pressed)

func _on_button_pressed():
	#hide the victory screen lol
	panel.visible = false
	panel.visible = false
	visible = false
	
	#enable player movement lolz
	if player:
		player.can_move = true
	
	#restart the level
	get_tree().reload_current_scene()

func _on_death_plane_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		show_defeat()
