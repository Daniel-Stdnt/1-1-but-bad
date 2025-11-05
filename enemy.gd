extends CharacterBody2D
@export var setspeed = 70
@export var gravity = 900

var speed = 0

var facing = -1

func _start():
	speed = setspeed

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	velocity.x = facing * speed
	$AnimatedSprite2D.flip_h = velocity.x > 0
	move_and_slide()
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider().name == "Player":
			collision.get_collider().hurt()
		#make the enemy bounce
		if collision.get_normal().x != 0:
			facing = sign(collision.get_normal().x)
			velocity.y = -100
	if position.y > 10000:
		queue_free()


func take_damage():
	queue_free()



#extends CharacterBody2D
#@export var speed = 10
#@export var gravity = -10
#
#var facing = 1
#
#
#func _physics_process(delta: float) -> void:
	#apply_central_impulse(Vector2(facing * speed, gravity))
	#$AnimatedSprite2D.flip_h = facing > 0
##	for i in get_slide_collision_count():
##		var collision = get_slide_collision(i)
##		if collision.get_collider().name == "Player":
##			collision.get_collider().hurt()
		##make the enemy bounce
##		if collision.get_normal().x != 0:
##			facing = sign(collision.get_normal().x)
##			velocity.y = -100
	#if position.y > 10000:
		#queue_free()
#
#
#func take_damage():
	#queue_free()
#
#
#func _on_detector_body_entered(body: Node2D) -> void:
	#if body.is_in_group("regular walls"):
		#facing = -facing
		#print("turning")
