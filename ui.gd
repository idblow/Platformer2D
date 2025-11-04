extends Label
func _process(delta: float): 
	text = "Health: " + str(Global.health) # Обновление каждый кадр
