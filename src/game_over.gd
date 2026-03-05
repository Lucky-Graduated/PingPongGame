extends Node2D


func _ready() -> void:
	$CanvasLayer/HighesScore.text = str(Score.highest_score)
	$CanvasLayer/CurrentScore.text = str(Score.player_score)

func _on_play_again_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
