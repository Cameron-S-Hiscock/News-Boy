extends Node

var combat := false
var pturn := true
var firstFight := false

func quit():
	get_tree().quit(0)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("quitGame"):
		quit()
