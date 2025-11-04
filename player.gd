extends CharacterBody2D
@export var speed:float = 400.0 # Скорость движения (пиксели/сек)
@export var jump_velocity:float =-750.0  # Сила прыжка (отрицательная для вверх)
var gravity:float=ProjectSettings.get_setting("physics/2d/default_gravity") # Гравитация из настроек проекта
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D # Ссылка на спрайт


func _physics_process(delta: float) -> void:
# Применяем гравитацию, если не на полу
	if not is_on_floor():
		velocity.y+=gravity*delta
	# Прыжок: Только если на полу и нажат Space (ui_accept по умолчанию)
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y=jump_velocity
		sprite.play("jump") # Воспроизвести анимацию прыжка
	# Горизонтальное движение
	var direction:float=Input.get_axis("ui_left", "ui_right") # -1 для влево, 1 для вправо
	if direction!=0:
		velocity.x=direction*speed
		sprite.play("run") # Анимация бега
		sprite.flip_h=direction<0 # Поворот спрайта влево/вправо
	else:
		velocity.x=move_toward(velocity.x,0,speed) # Замедление
		sprite.play("idle") # Анимация стояния
	# Применить движение и обработать коллизии
	move_and_slide()
