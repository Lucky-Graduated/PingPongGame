extends CharacterBody2D
class_name BALL

@export var speed : float = 300.0


func _ready() -> void:
	#start()
	$"../Timer".start()

func start():
	var angle = randf_range(deg_to_rad(30), deg_to_rad(60))
	if randi() % 2==0:
		angle = PI - angle
	
	velocity = Vector2.from_angle(angle) * speed
	

func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())

#if the ball goes outside of the screen
