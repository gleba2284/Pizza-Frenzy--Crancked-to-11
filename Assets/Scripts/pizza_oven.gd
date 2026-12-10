extends Sprite2D

@onready var area_2d: Area2D = $Area2D
var cookingpercent = 0
var cooking = false
var parent : Node2D
var sound = false
@onready var progress_bar: ProgressBar = $ProgressBar
@onready var marker: Marker2D = $Exit
@onready var ejectbut: Button = $Eject
var overtime = 0
@onready var ding: AudioStreamPlayer = $"../PizzaOven3/Ding"
@onready var ovensound: AudioStreamPlayer = $"../PizzaOven3/Oven"
@onready var buttonsound: AudioStreamPlayer = $Button


func _ready() -> void:
	area_2d.area_entered.connect(_on_enter)
	ejectbut.pressed.connect(eject)


func _on_enter(area):
	parent = area.get_parent()
	if parent.is_in_group("Cooked") or not parent.is_in_group("Cookable") or cooking:
		return
	parent.add_to_group("Cooking")
	cooking = true
	parent.global_position = self.global_position

func _process(delta: float) -> void:
	if cooking:
		if ovensound and not ovensound.playing and not sound:
			ovensound.play()
		progress_bar.value += delta * 10
		if progress_bar.value >= 100:
			if ding and not sound:
				sound = true
				ding.play()
			if ovensound and ovensound.playing:
				ovensound.stop()
			parent.modulate = Color("ffd0c6")
			parent.add_to_group("Cooked")
			overtime += delta
			if overtime >= 5:
				parent.modulate = Color("875c42ff")
				parent.add_to_group("Burnt")

func eject():
	if buttonsound:
		buttonsound.play()
	if parent and cooking and progress_bar.value >= 100:
		parent.remove_from_group("Cooking")
		parent.global_position = marker.global_position
		progress_bar.value = 0
		overtime = 0
		parent = null
		cooking = false
		sound = false
