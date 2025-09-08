# Dentro do arquivo: camada_mar.gd
extends Node2D

func _ready():
	# Procura por todos os nós filhos que são AnimatedSprite2D
	for child in get_children():
		if child is AnimatedSprite2D:
			# Se for um AnimatedSprite2D, inicia a animação "default"
			child.play("default")
