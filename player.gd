extends CharacterBody2D

var speed = 100
var last_direction := Vector2(1,0)

func _physics_process(delta):
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	move_and_slide()
	
	if direction.lenght() > 0:
		last_direction = direction
	else: play_idle_animation(last_direction)
		
		
func play_walk_animation(direction):
	if direction.x > 0:
		$AnimatedSprite2D.play("walk_right")
	elif direction.x < 0:
		$AnimatedSprite2D.play("walk_left")
	elif direction.y > 0:
		$AnimatedSprite2D.play("walk_down")
	elif direction.y < 0:
		$AnimatedSprite2D.play("walk_up")
		
func play_idle_animation(direction):
	if direction.x > 0:
		$AnimatedSprite2D.play("idle")
	elif direction.x < 0:
		$AnimatedSprite2D.play("idle")
	elif direction.y > 0:
		$AnimatedSprite2D.play("idle")
	elif direction.y < 0:
		$AnimatedSprite2D.play("idle")
