extends Node
class_name PlayerMovement

func move(p: CharacterBody2D, d:Vector2, s: float) -> void:
	d = Input.get_vector("moveLeft", "moveRight", "moveUp", "moveDown")
	d.normalized()
	p.velocity = d * s
	p.move_and_slide()
	
	for c in p.get_slide_collision_count():
		var collision = p.get_slide_collision(c)
		var collider = collision.get_collider()
		
		if collider is Enemy:
			data.combat = true
			p.get_tree().change_scene_to_file("res://scenes/combatScenes/combat.tscn")
		elif collider is NPC:
			collider.dialogue()
