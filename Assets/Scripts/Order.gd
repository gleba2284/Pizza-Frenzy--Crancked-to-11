extends TextureRect

@onready var Patience: ProgressBar = $Patience
@onready var root: Node2D = get_tree().root.get_child(0)
@export var activated: bool = false
@export var speed = 2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not activated:
		return
	Patience.value -= delta * speed
	if Patience.value <= 0:
		if root.has_method("_review"):
			root._review(-10,true)
		queue_free()
