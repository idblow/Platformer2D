extends Area2D
@export var points_h: int = 10 # Экспортируемый параметр для баллов (изменяйте в инспекторе) 
signal collected(points: int) # Сигнал с параметром 
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D # Ссылка на спрайт
func _ready(): 
	body_entered.connect(_on_body_entered) 
	collected.connect(Global.add_health)

func _on_body_entered(body: Node2D): 
	if body.name == "Player": # Проверяем, что это игрок 
		emit_signal("collected", points_h) 
		queue_free() # Удалить бонус


func _on_collision_shape_2d_ready() -> void:
	pass # Replace with function body.
