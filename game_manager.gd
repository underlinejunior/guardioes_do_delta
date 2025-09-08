extends Node

var shell_count = 0
var is_popup_visible = false

@onready var player = get_node("/root/Fase1/Player")
@onready var shell_counter_label = get_node("/root/Fase1/UILayer/Control/ContadorConchas/ContadorLabel")
@onready var fun_fact_popup = get_node("/root/Fase1/UILayer/FunFactPopup")
@onready var fun_fact_label = get_node("/root/Fase1/UILayer/FunFactPopup/PanelContainer/Label")

# O texto de curiosidade com a formatação BBCode corrigida
var fun_fact = "O litoral do Piauí é um refúgio para tartarugas marinhas. \nQuatro das cinco espécies existentes no Brasil desovam nas praias do estado,\nincluindo a ameaçada tartaruga-de-couro."

func _ready():
	shell_counter_label.text = str(shell_count)
	fun_fact_popup.hide()
	
func _input(event):
	# Se a tela de curiosidade estiver visível, processa o input
	if is_popup_visible:
		# Verifica o clique do mouse.
		if event is InputEventMouseButton and event.pressed:
			hide_fun_fact_popup()
		
		# Verifica o botão de ação (SPACE).
		# A verificação 'is_action_pressed' no 'event' e 'is_pressed()'
		# garante que o código só é executado uma vez por pressionar.
		if event.is_action_pressed("ui_close_popup") and event.is_pressed():
			hide_fun_fact_popup()
			
func pick_up_shell():
	shell_count += 1
	shell_counter_label.text = str(shell_count)
	
	# Mostra a curiosidade
	show_fun_fact_popup()

func show_fun_fact_popup():
	# Atribui o texto ao label
	fun_fact_label.text = fun_fact
	fun_fact_popup.show()
	is_popup_visible = true
	# Pausa o jogo para evitar que o jogador se mova
	get_tree().paused = true
	
func hide_fun_fact_popup():
	fun_fact_popup.hide()
	is_popup_visible = false
	# Retoma o jogo
	get_tree().paused = false
