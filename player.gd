extends CharacterBody2D

# Defina as velocidades de andar e correr
@export var walk_speed = 300.0
@export var run_speed = 500.0
@export var jump_velocity = -500.0
@export var gravity = 980.0

# Velocidade extra ao pegar a concha
@export var boost_speed = 700.0
var is_boosting: bool = false

@onready var animated_sprite = $AnimatedSprite2D

func _physics_process(delta):
	# Se o jogo estiver pausado (tela de curiosidade aberta), saia da função imediatamente
	if get_tree().paused:
		return

	# Lógica de Gravidade e Pulo
	if not is_on_floor():
		velocity.y += gravity * delta

	if is_on_floor() and Input.is_action_just_pressed("ui_up"):
		velocity.y = jump_velocity

	# Lógica de Movimento Lateral
	var direction = Input.get_axis("ui_left", "ui_right")

	# Define a velocidade atual
	var current_speed = walk_speed
	if is_boosting:
		current_speed = boost_speed
	elif Input.is_action_pressed("run"):
		current_speed = run_speed

	if direction:
		velocity.x = direction * current_speed
	else:
		velocity.x = 0

	# Atualiza a animação
	update_animation(direction)

	# Move o personagem
	move_and_slide()


func update_animation(direction):
	# Animação de Pulo
	if not is_on_floor():
		if animated_sprite.animation != "Jump":
			animated_sprite.play("Jump")

	# Lógica para alternar entre "Walk", "Run" e "Idle"
	elif direction != 0:
		if is_boosting:
			if animated_sprite.animation != "Run": # pode usar Run pra boost também
				animated_sprite.play("Run")
		elif Input.is_action_pressed("run"):
			if animated_sprite.animation != "Run":
				animated_sprite.play("Run")
		else:
			if animated_sprite.animation != "Walk":
				animated_sprite.play("Walk")
		animated_sprite.flip_h = direction < 0
	else:
		if animated_sprite.animation != "Idle":
			animated_sprite.play("Idle")


# Função chamada ao coletar uma concha
func on_collect_shell():
	if not is_boosting:
		is_boosting = true
		await get_tree().create_timer(1.5).timeout
		is_boosting = false
