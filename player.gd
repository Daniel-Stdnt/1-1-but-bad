extends RigidBody2D

var acceleration : float = 30.0
var jump_acceleration : float = -500.0


var is_jumping = false
var can_move = true
var items_collected: int = 0

@onready var sprite = $AnimatedSprite2D

func _ready() -> void:
	pass
	
func _process(delta: float) -> void:
	if not can_move:
		return
		
	if Input.is_action_pressed("forward"):
		apply_central_impulse(Vector2(acceleration, -1.5))
		if not is_jumping:
			sprite.animation = "walk"
		sprite.flip_h = false
	elif Input.is_action_pressed("backward"):
		apply_central_impulse(Vector2(-acceleration, -1.5))
		if not is_jumping:
			sprite.animation = "walk"
		sprite.flip_h = true
	else:
		apply_central_impulse(Vector2.ZERO)
		if not is_jumping:
			sprite.animation = "idle"
	
	if Input.is_action_just_pressed("jump") and not is_jumping:
		apply_central_impulse(Vector2(0,jump_acceleration))
		sprite.animation = "jump"
		is_jumping = true
		#wait like a couple of seconds, then go back to idle
		await get_tree().create_timer(0.75).timeout
		is_jumping = false
		sprite.animation = "idle"
	
	

func collect_items(amount: int) -> void:
	items_collected += amount
	update_ui()


func update_ui():
	var ui = get_parent().get_node("UI")
	if ui:
		ui.update_ui()


func hurt():
	var gameover = get_parent().get_node("deathScreen")
	gameover.show_defeat()


func _on_area_2d_body_entered(body: Node2D) -> void:
	print("yeah this is doing stuff")
	if body.is_in_group("enemy"):
		print("enemy recognize")
		if body.y > get_position().y:
			body.take_damage()
