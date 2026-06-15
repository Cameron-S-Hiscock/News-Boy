extends PathFollow2D
class_name AttackPath

const SPEED: float = 700.0
var move := false

func _process(delta: float) -> void:
	if move:
		progress += SPEED * delta
		if progress_ratio >= 1.0:
			move = false
			$attack/Sprite2D.visible = false
			progress_ratio = 0.0
