extends CharacterBody2D

var direction : Vector2 = Vector2.ZERO
var sprite_direction : String = "down"
var state : String = "idle"

# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

func set_direction():
	if(velocity.x > 0):
		sprite_direction = "right"
	elif(velocity.x < 0):
		sprite_direction = "left"
	elif(velocity.y > 0):
		sprite_direction = "down"
	elif(velocity.y < 0):
		sprite_direction = "up"

# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

func _physics_process(_delta: float) -> void:

	direction.y = Input.get_axis("up", "down")
	direction.x = Input.get_axis("left", "right")
	
	if!(direction.x != 0 and direction.y != 0):
		velocity = direction * 30
	
	move_and_slide()
	
# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

func _process(_delta: float) -> void:
	
	set_direction()
	
	match state:
		"idle":
			if(direction):
				state = "walk"
			
			$AnimatedSprite2D.play(str("walk_", sprite_direction))
			$AnimatedSprite2D.pause()
		"walk":
			if(!direction):
				state = "idle"
			
			$AnimatedSprite2D.play(str("walk_", sprite_direction))
	
