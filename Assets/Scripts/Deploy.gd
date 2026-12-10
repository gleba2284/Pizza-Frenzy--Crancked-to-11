extends Sprite2D

var totalingredients = ["Cheese","Pepperoni","Sausage"]
@onready var area_2d: Area2D = $Area2D
@onready var root: Node2D = get_tree().root.get_child(0)

func _ready() -> void:
	area_2d.area_entered.connect(_on_enter)


func _on_enter(_area: Area2D) -> void:
	for v in area_2d.get_overlapping_areas():
		var parent = v.get_parent()
		var ingredients: Dictionary = {}
		for b in totalingredients:
			var has_ing = false
			for ing in parent.get_children():
				#print(ing.name + " is in group " + b + " : " + str(ing.is_in_group(b)))
				if ing.is_in_group(b):
					has_ing = true
			ingredients.set(b,has_ing)
		ingredients.set("Cooked",parent.is_in_group("Cooked"))
		ingredients.set("Burnt",parent.is_in_group("Burnt"))
		print(ingredients)
		root._deploy(ingredients)
		v.get_parent().queue_free()
