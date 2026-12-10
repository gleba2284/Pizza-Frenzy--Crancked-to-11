extends Sprite2D

@onready var area_2d: Area2D = $Area2D
@onready var trash: AudioStreamPlayer = $Trash

func _ready() -> void:
	area_2d.area_entered.connect(_on_enter)


func _on_enter(_area: Area2D) -> void:
	if trash:
		trash.play()
	for v in area_2d.get_overlapping_areas():
		v.get_parent().queue_free()
