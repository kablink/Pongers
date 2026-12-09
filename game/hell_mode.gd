extends Sprite2D

var score := [0, 0] #0:Player, 1: CPU
const PADDLE_SPEED  : int = 500
const WIN_SCORE : int = 5

func _on_hell_ball_timer_timeout() -> void:
	$HellBall.new_ball()
	
func _on_score_left_body_entered(body: Node2D) -> void:
	#CPU gains a point
	score[1] += 1
	$HUD/HellCPUScore.text = str(score[1])
	if score[1] >= WIN_SCORE:
		end_game()
		return
	#regenerate ball
	$HellBallTimer.start()
	
func _on_score_right_body_entered(body: Node2D) -> void:
	#Player1 gains a point
	score[0] += 1
	$HUD/HellPlayer1Score.text = str(score[0])
	if score[0] >= WIN_SCORE:
		end_game()
		return
	#regenerate ball
	$HellBallTimer.start()
	
func end_game() -> void:
	get_tree().change_scene_to_file.call_deferred("res://scenes/game_over_hell.tscn")
