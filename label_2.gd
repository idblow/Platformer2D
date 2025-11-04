extends Label
func _process(delta: float): 
	text = "Score: " + str(Global.score) # Обновление каждый кадр
