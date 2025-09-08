extends Area2D

# Configurações do efeito de pulsar
@export var pulse_speed: float = 2.0
@export var min_energy: float = 0.6
@export var max_energy: float = 1.2

var is_picked_up: bool = false
var time: float = 0.0

@onready var sprite: Sprite2D = $Sprite2D
@onready var light: PointLight2D = $PointLight2D

func _ready():
	# Conecta a colisão com o jogador
	body_entered.connect(on_body_entered)

func _process(delta):
	if is_picked_up:
		return

	# Atualiza tempo para o "respirar"
	time += delta * pulse_speed

	# Faz a luz pulsar suavemente entre min e max
	light.energy = lerp(min_energy, max_energy, (sin(time) + 1.0) / 2.0)

# Quando o jogador coleta a concha
func on_body_entered(body):
	if body.name == "Player" and not is_picked_up:
		is_picked_up = true

		# Some visualmente
		sprite.hide()
		light.hide()
		$CollisionShape2D.set_deferred("disabled", true)

		# Dá o boost no Player
		if body.has_method("on_collect_shell"):
			body.on_collect_shell()

		# Atualiza o GameManager (se existir)
		var gm = get_tree().root.get_node_or_null("/root/Fase1/UILayer/GameManager")
		if gm and gm.has_method("pick_up_shell"):
			gm.pick_up_shell()

		# Remove a concha com segurança
		call_deferred("queue_free")
