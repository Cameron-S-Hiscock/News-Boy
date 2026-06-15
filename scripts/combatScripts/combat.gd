extends Node2D
class_name Combat

@onready var enemyAttackPath = $attacks/enemyAttackPath/Path2D/PathFollow2D
@onready var playerAttackPath = $attacks/playerAttackPath/Path2D/PathFollow2D
@onready var explosion = $attacks/explosions/explosion

var attack := false

func fight(p: CharacterBody2D, e: RigidBody2D) -> void:
	attack = true
	e.health -= playerStats.physicalAttack - e.physicalDefense
	data.pturn = false

func magic(p: CharacterBody2D, e: RigidBody2D) -> void:
	attack = true
	e.health -= playerStats.magicAttack - e.magicDefense
	data.pturn = false

func item(p: CharacterBody2D, e: RigidBody2D) -> void:
	explosion.visible = true
	e.health -= 30
	await get_tree().create_timer(0.5).timeout
	explosion.visible = false
	data.pturn = false

func run(p: CharacterBody2D, e: RigidBody2D) -> void:
	if playerStats.combatSpeed >= e.combatSpeed:
		p.get_tree().change_scene_to_file("res://scenes/main.tscn")
		p.position = playerStats.mainppos
		data.combat = false
		npcLines.line = "flee"
	data.pturn = false

func checkHealth(p: CharacterBody2D, e: RigidBody2D) -> void:
	if e.health <= 0:
		p.get_tree().change_scene_to_file("res://scenes/main.tscn")
		p.position = playerStats.mainppos
		if !data.firstFight:
			data.firstFight = true
			npcLines.line = "firstFight"
		data.combat = false
	if playerStats.health <= 0:
		data.quit()

func _ready() -> void:
	$player/playerHealth.text = str(playerStats.health)
	$enemy/enemyHealth.text = str($enemy.health)
	explosion.visible = false

func _process(_delta: float) -> void:
	checkHealth($player, $enemy)
	$player/playerHealth.text = str(playerStats.health)
	$enemy/enemyHealth.text = str($enemy.health)
	
	if !data.pturn:
		attack = true
		$enemy.enemyAttack($enemy, "physical")
		if !enemyAttackPath.move:
			$attacks/enemyAttackPath/Path2D/PathFollow2D/attack/Sprite2D.visible = true
			enemyAttackPath.progress_ratio = 0.0
			enemyAttackPath.move = true
		elif !playerAttackPath.move:
			$attacks/playerAttackPath/Path2D/PathFollow2D/attack/Sprite2D.visible = true
			playerAttackPath.progress_ratio = 0.0
			playerAttackPath.move = true
		attack = false
