extends Node2D
#class_name score


#var player_score :int = 0
#var enemy_score :int = 0

func player_add():
	Score.player_score += 1
	print(3+4)

func enemy_add():
	Score.enemy_score += 1


func _on_right_body_entered(_body: CharacterBody2D) -> void:
	player_add()
	$Scores/playerScore.text = str(Score.player_score)

func _on_left_body_entered(_body: CharacterBody2D) -> void:
	enemy_add()
	$Scores/enemyScore.text = str(Score.enemy_score)
