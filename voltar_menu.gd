extends Button

@export var cena_destino: String = "res://Scenes/home.tscn"

func _ready():
	# Conecta o clique automaticamente
	pressed.connect(_on_pressed)

func _on_pressed():
	if FileAccess.file_exists(cena_destino):
		get_tree().change_scene_to_file(cena_destino)
	else:
		push_warning("Cena destino não encontrada: " + cena_destino)
