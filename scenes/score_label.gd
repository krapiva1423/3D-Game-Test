extends Label

var score: int = 0

func _on_enemy_squashed():
	score += 1
	text = "Score: %s" % score
