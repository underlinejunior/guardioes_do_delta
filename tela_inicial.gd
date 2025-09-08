extends Control

func _ready():
	$VBoxContainer/BotaoComecar.pressed.connect(_on_botao_comecar)
	$VBoxContainer/BotaoInstrucoes.pressed.connect(_on_botao_instrucoes)
	$VBoxContainer/BotaoSobre.pressed.connect(_on_botao_sobre)

func _on_botao_comecar():
	get_tree().change_scene_to_file("res://Scenes/Fase1.tscn") # Troque para sua cena do jogo

func _on_botao_instrucoes():
	get_tree().change_scene_to_file("res://Scenes/instrucoes.tscn")

func _on_botao_sobre():
	get_tree().change_scene_to_file("res://Scenes/sobre.tscn")
