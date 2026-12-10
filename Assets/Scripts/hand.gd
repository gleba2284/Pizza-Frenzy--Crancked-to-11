extends Sprite2D

const HAND_DRAGGING = preload("res://Assets/Textures/Hand/Hand Dragging.png")
const HAND = preload("res://Assets/Textures/Hand/Hand.png")

@onready var grab: AudioStreamPlayer = $Grab

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.is_pressed():
			texture = HAND_DRAGGING
			grab.play()
		else:
			texture = HAND

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position = get_global_mouse_position() + Vector2(0,320)
