extends Area2D
class_name Attack

var type : String
var damage := 0

var attackSprites = {
	"bladePhysical" : preload("res://assets/sprites/combatSprites/blade.png"),
	"explode" : preload("res://assets/sprites/combatSprites/explode.png"),
	"fireMagic" : preload("res://assets/sprites/combatSprites/redMagic.png"),
	"iceMagic" : preload("res://assets/sprites/combatSprites/blueMagic.png")
}
