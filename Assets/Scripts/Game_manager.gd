extends Node2D
@onready var stars: TextureProgressBar = $Stars
var totalingredients = ["Cheese", "Pepperoni", "Sausage"]
@onready var orderbase: TextureRect = $Order
@onready var Orderscreen: FlowContainer = $Table/Orders/ColorRect/FlowContainer
var orderscomp = 0
var tutorial = true
var chaos = false
var phase2 = false
var pdb = true
@onready var red: ColorRect = $Red
@onready var fire: Node = $Fire
@onready var game_over_screen: Node2D = $GameOverScreen
@onready var timer: Timer = $Countdown/Timer
@onready var time_text: Label = $Countdown/Time
@onready var win_screen: Node2D = $WinScreen
@onready var countdown: Label = $Countdown
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_create_order(totalingredients, false,100)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if orderscomp == 1 and tutorial:
		tutorial = false
		chaos = true
		red.visible = true
	elif orderscomp == 10 and not phase2 and pdb:
		phase2 = true
		pdb = false
		for v in fire.get_children():
			if v is CPUParticles2D:
				v.emitting = true
	if tutorial:
		return
	if chaos:
		chaos = false
		var wait = 2.0
		for i in 10:
			_random_order(true, 2.0 / (i / 2.0))
			await get_tree().create_timer(wait).timeout
			wait = wait / 2
	countdown.visible = not timer.is_stopped()
	if not timer.is_stopped():
		time_text.text = "0:" + str(int(ceil(timer.time_left)))
	if phase2:
		timer.start()
		phase2 = false
		_random_order(true, 100.0 / randf_range(30, 60))
		while true:
			if timer.is_stopped():
				win_screen.visible = true
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
				break
			await get_tree().create_timer(randf_range(4, 6)).timeout
			_random_order(true, 100.0 / randf_range(15, 30))
	if orderscomp > 22 and Orderscreen.get_children().size() == 0:
		pass
func _random_order(patience,speed):
	var ingredients = []
	for v in totalingredients:
		if v == "Cheese":
			if randi_range(0,3) != 1:
				ingredients.append(v)
		else:
			if randi_range(0,1) == 1:
				ingredients.append(v)
	_create_order(ingredients,patience,speed)
	
func _create_order(Ingredients,patience,speed):
	print(Ingredients)
	var orderclone = orderbase.duplicate()
	Orderscreen.add_child(orderclone)
	_update_pizza(orderclone, Ingredients)
	if "activated" in orderclone:
		orderclone.activated = patience
	if "speed" in orderclone:
		orderclone.speed = speed

func _deploy(ings: Dictionary):
	var correct = null
	if Orderscreen.get_children().size() < 1:
		return
	for order in Orderscreen.get_children():
		var ingfol = order.get_node_or_null("Ingredients")
		if not ingfol:
			continue
		var i = 0
		for ing in ingfol.get_children():
			if ing.visible == ings[ing.name]:
				print(ing.name)
				i += 1
			#else:
				#print(ing.name + " = Order : " + str(ing.visible) + " Deployed : " + str(ings[ing.name]))
		if i == ings.size() - 2 and ings["Cooked"] and not ings["Burnt"]:
			correct = order
	if correct:
		
		print("CORRECT")
		_review(5,true)
		correct.queue_free()
	else:
		_review(-10,true)
		print("NOOO!")
		Orderscreen.get_children()[0].queue_free()
		#print("NOO!! Ings size = " + str(ings.size() - 2) + ", i = " + str(i) + ", Burnt = " + str(ings["Burnt"]) + ", Cooked = " + str(ings["Cooked"]))
	print(orderscomp)
	#for v in ings:
	#	print(v + " : " + str(ings[v]) + " Order : ")

func _update_pizza(order: TextureRect, ingredients: Array):
	var ingfol = order.get_node_or_null("Ingredients")
	if ingfol:
		for v in totalingredients:
			var ingredient = ingfol.get_node_or_null(str(v))
			if ingredient:
				ingredient.visible = ingredients.has(v)

func _review(num,count):
	#print(num)
	if count:
		orderscomp += 1
	stars.value += num
	if stars.value <= 0:
		print("gameover")
		game_over_screen.visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
