extends CharacterBody2D

@export_category("Speeds")
@export var speed : int = 300

@onready var ball: BALL = %Ball


func movements():
	var direction = (ball.position - position).normalized()
	velocity.y = direction.y * speed
	position.x = 1272

func _physics_process(_delta: float) -> void:
	movements()
	move_and_slide()
