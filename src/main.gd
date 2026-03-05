extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var ball: BALL = %Ball
@onready var computer: CharacterBody2D = $Computer
var win_size : Vector2
var health : int = 100

func _ready() -> void:
	win_size = get_viewport_rect().size

func _process(_delta: float) -> void:
	die()

func player_add():
	Score.player_score += 1

func enemy_add():
	Score.enemy_score += 1

func _on_right_body_entered(_body: CharacterBody2D) -> void:
	player_add()
	$Scores/playerScore.text = str(Score.player_score)
	reset_state()

func _on_left_body_entered(_body: CharacterBody2D) -> void:
	enemy_add()
	$Scores/enemyScore.text = str(Score.enemy_score)
	health -= 20
	$Scores/Health.value = health
	reset_state()

func _on_timer_timeout() -> void:
	%Ball.start()

func reset_state():
	player.global_position.y = win_size.y/2
	computer.global_position.y = win_size.y/2
	ball.global_position = Vector2(win_size.x /2, win_size.y /2)
	ball.velocity = Vector2.ZERO
	ball.start()

func die():
	if health==0:
		get_tree().change_scene_to_file("res://scenes/GameOver.tscn")
