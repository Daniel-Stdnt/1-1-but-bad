extends CanvasLayer

@onready var button = $Button
@onready var panel = $Panel
@onready var player = get_parent().get_node("Player")

func _ready():
	panel.visible = true
	button.visible = true
	button.pressed.connect(_on_button_pressed)
	
	if player:
		player.can_move = false
	
	

func _on_button_pressed():
	#hide the cutscene lol
	panel.visible = false
	panel.visible = false
	visible = false
	
	#enable player movement lolz
	if player:
		player.can_move = true
		
	for e in get_tree().get_nodes_in_group("enemy"):
		if e:
			e._start()
