extends Sprite2D

@export var Is_On_tray := true
@export var Is_Dough := false
var area : Area2D
var Dragging := false
var dragoffset := Vector2.ZERO
const ingredients = ["Cheese", "Pepperoni", "Sausage"]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Is_Dough:
		area = get_node("Area2D")

func _unhandled_input(event: InputEvent) -> void:
	if self.is_in_group("Attached") or self.is_in_group("Cooking"):
		Dragging = false
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if not Dragging and event.is_pressed():
			if get_rect().has_point(to_local(get_global_mouse_position())):
				dragoffset = get_global_mouse_position() - global_position
				if Is_On_tray:
					var clone = self.duplicate()
					get_parent().add_child(clone)
					#print("clone")
					clone.Is_On_tray = false
					clone.Dragging = true
					return
				Dragging = true
				if self.is_in_group("On_Tray"):
					self.remove_from_group("On_Tray")
		elif not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			Dragging = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Dragging:
		global_position = get_global_mouse_position() - dragoffset
	if Is_Dough and area and not Is_On_tray:
		for v in area.get_overlapping_areas():
			var parent = v.get_parent()
			if parent.is_in_group("Attached"):
				return
			var already_has_ingredient = false
			for ingredient in ingredients:
				if parent.is_in_group(ingredient):
					if get_meta(ingredient, false):
						already_has_ingredient = true
						break
					else:
						set_meta(ingredient, true)
			if already_has_ingredient:
				continue
			if (not "Is_On_tray" in parent or not parent.Is_On_tray) and parent.is_in_group("Ingredient"):
				Dragging = false
				parent.Dragging = false
				parent.add_to_group("Attached")
				parent.reparent(self, true)
				parent.global_position = global_position
				v.queue_free()
				
