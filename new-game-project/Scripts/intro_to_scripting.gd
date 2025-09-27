extends Node2D

var score = 0
var move_speed : float = 2.5
var game_over : bool = false
var ability : String = "slash"

func _ready():
	print("Score: " + str(score))
	score = "Test"
	print("Score: " + score)
	print("Move Speed: " + str(move_speed))
	print("Game Over: ", str(game_over))
	print("Ability: ", str(ability))
	
	game_over = _has_won(120)
	if game_over == true:
		print("You Won the Game!")
	else:
		print("You have not yet Won the Game :(.")

func _has_won(score: int) -> bool:
	if score >= 100:
		return true
	else:
		return false
