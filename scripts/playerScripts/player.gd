extends CharacterBody2D
class_name Player

const MOVEMENT_MANAGER = preload("res://scripts/playerScripts/playerMovement.gd")
const COMBAT = preload("res://scripts/combatScripts/combat.gd")

const MOVE_SPEED: float = 300.0
var direction := Vector2.ZERO
var playerMovement = MOVEMENT_MANAGER.new()

func _physics_process(_delta: float) -> void:
	if !data.combat:
		playerMovement.move(self, direction, MOVE_SPEED)
		playerStats.mainppos = position
