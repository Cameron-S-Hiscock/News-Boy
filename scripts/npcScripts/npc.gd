extends RigidBody2D
class_name NPC

func dialogue() -> void:
	if name == "npcGreet":
		$dialogue.text = npcLines.lines[npcLines.line]
	elif name == "npcEnd":
		$dialogue.text = "Thank you for playing\n through the demo!"
	$dialogue.visible = true

func _ready() -> void:
	$dialogue.visible = false
