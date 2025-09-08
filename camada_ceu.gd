# Dentro do arquivo: camada_ceu.gd
extends Node2D

@export var velocidade := Vector2(-30, 0)

var sprites: Array[Sprite2D] = []
var sprite_width: float = 0.0

func _ready():
	# Encontra automaticamente todos os sprites de céu filhos
	for child in get_children():
		if child is Sprite2D:
			sprites.append(child)
	
	if sprites.is_empty():
		return # Não faz nada se não houver sprites
		
	sprite_width = sprites[0].texture.get_width()
	
	if sprites.size() < 2:
		# Este aviso é útil caso você esqueça de colocar o segundo sprite
		print("AVISO: O efeito de scroll em 'camada_ceu' funciona melhor com 2 ou mais sprites.")

func _process(delta: float):
	if sprites.size() < 2:
		return # O scroll só funciona com 2 ou mais sprites

	for sprite in sprites:
		sprite.position += velocidade * delta

		if sprite.position.x < -sprite_width:
			sprite.position.x += sprites.size() * sprite_width
