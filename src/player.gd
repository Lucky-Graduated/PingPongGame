extends CharacterBody2D

@export var speed := 100
var direction_y : float

func get_input():
	direction_y = Input.get_axis("move_up","move_down")
	velocity.y = direction_y * speed

func  _physics_process(_delta: float) -> void:
	get_input()
	move_and_slide()
