extends Node
class_name Enemy

var health := 100
var physicalAttack := 15
var magicAttack := 15
var physicalDefense := 5
var magicDefense := 5
var combatSpeed := 5

func enemyAttack(e: RigidBody2D, t: String) -> void:
	if t == "physical":
		playerStats.health -= e.physicalAttack - playerStats.physicalDefense
	elif t == "magic":
		playerStats.health -= e.magicAttack - playerStats.magicDefense
	data.pturn = true

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	pass
