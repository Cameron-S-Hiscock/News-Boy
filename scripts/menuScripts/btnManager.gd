extends HBoxContainer
class_name BtnManager

@onready var player = $"../../player"
@onready var enemy = $"../../enemy"
@onready var combatManager = $"../.."

var selectedBtn := 0

var icons = {
	"blank" : preload("res://assets/sprites/menuSprites/btnBlank.png"),
	"blankSelected" : preload("res://assets/sprites/menuSprites/btnBlankSelected.png"),
	"fight" : preload("res://assets/sprites/menuSprites/btnFight.png"),
	"fightSelected" : preload("res://assets/sprites/menuSprites/btnFightSelected.png"),
	"item" : preload("res://assets/sprites/menuSprites/btnItems.png"),
	"itemSelected" : preload("res://assets/sprites/menuSprites/btnItemsSelected.png"),
	"magic" : preload("res://assets/sprites/menuSprites/btnMagic.png"),
	"magicSelected" : preload("res://assets/sprites/menuSprites/btnMagicSelected.png"),
	"quit" : preload("res://assets/sprites/menuSprites/btnQuit.png"),
	"quitSelected" : preload("res://assets/sprites/menuSprites/btnQuitSelected.png"),
	"run" : preload("res://assets/sprites/menuSprites/btnRun.png"),
	"runSelected" : preload("res://assets/sprites/menuSprites/btnRunSelected.png")
}

@onready var buttons = [
	$fightBtn,
	$magicBtn,
	$itemBtn,
	$runBtn
]

func selectBtn(btn: int, btns: Array):
	var b = btns[btn]
	for button in btns:
		match button.type:
			"fight":
				button.icon = icons["fight"]
			"magic":
				button.icon = icons["magic"]
			"item":
				button.icon = icons["item"]
			"run":
				button.icon = icons["run"]
			"quit":
				button.icon = icons["quit"]
			_:
				button.icon = icons["blank"]
	match b.type:
		"fight":
			if !b.selected:
				b.icon = icons["fightSelected"]
			else:
				b.icon = icons["fight"]
		"magic":
			if !b.selected:
				b.icon = icons["magicSelected"]
			else:
				b.icon = icons["magic"]
		"item":
			if !b.selected:
				b.icon = icons["itemSelected"]
			else:
				b.icon = icons["item"]
		"run":
			if !b.selected:
				b.icon = icons["runSelected"]
			else:
				b.icon = icons["run"]
		"quit":
			if !b.selected:
				b.icon = icons["quitSelected"]
			else:
				b.icon = icons["quit"]
		_:
			if !b.selected:
				b.icon = icons["blankSelected"]
			else:
				b.icon = icons["blank"]

func _ready() -> void:
	$fightBtn.pressed.connect(combatManager.fight)
	$fightBtn.type = "fight"
	$magicBtn.pressed.connect(combatManager.magic)
	$magicBtn.type = "magic"
	$itemBtn.pressed.connect(combatManager.item)
	$itemBtn.type = "item"
	$runBtn.pressed.connect(combatManager.run)
	$runBtn.type = "run"
	for btn in buttons:
		btn.custom_minimum_size = Vector2(32,32)
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL

func _input(event: InputEvent) -> void:
	if !$"../..".attack:
		if data.pturn:
			if event.is_action_pressed("moveLeft"):
				selectedBtn -= 1
				if selectedBtn < 0:
					selectedBtn = 3
				selectedBtn %= buttons.size()
			if event.is_action_pressed("moveRight"):
				selectedBtn += 1
				selectedBtn %= buttons.size()
			selectBtn(selectedBtn, buttons)
			if event.is_action_pressed("accept"):
				buttons[selectedBtn].pressed.emit(player, enemy)
