extends Area2D

@export var curiosidade: String

func _on_body_entered(body):
	if body.name == "Player":
		var label = get_tree().root.get_node("Main/UI/Label")
		label.text = curiosidade
		label.show()
		queue_free()
