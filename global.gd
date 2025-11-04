extends Node 
var score: int = 0 # Текущий счет 
var health: int = 10
func add_score(points: int): 
	score += points 
	print("New score: ", score) 
	
func add_health(points_h: int):
	health += points_h
	print("New health: ", health) 
