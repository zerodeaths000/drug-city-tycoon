extends PanelContainer

var health: int = 200
var max_health: int = 200
var armor: int = 200
var max_armor: int = 200

@onready var h_bar = $HeaderContainer/HeaderPadding/RightStats/Health/HealthBar
@onready var a_bar = $HeaderContainer/HeaderPadding/RightStats/Armor/ArmorBar

var h_text_label: String = "HealthAmount"
var a_text_label: String = "ArmorAmount"

func h_update_bar(difference: int):
	var text_label = h_bar.get_node(h_text_label)

	h_bar.max_value = max_health

	var updated_health = health + difference
	health += difference

	if(updated_health < 0):
		health = 0
	elif (updated_health > max_health):
		health = max_health

	h_bar.value = health
	
	text_label.text = str(health) + "/" + str(max_health)
	
	var style_box = h_bar.get_theme_stylebox("fill")
	var ratio = float(health) / float(max_health)
	
	if ratio > 0.7:
		style_box.bg_color = Color("2ecc71")
	elif ratio > 0.3:
		style_box.bg_color = Color("f1c40f")
	else:
		style_box.bg_color = Color("e74c3c")

func a_update_bar(difference: int):
	var text_label = a_bar.get_node(a_text_label)

	a_bar.max_value = max_armor

	var updated_armor = armor + difference
	armor += difference

	if(updated_armor < 0):
		armor = 0
	elif (updated_armor > max_armor):
		armor = max_health

	a_bar.value = armor
	
	text_label.text = str(armor) + "/" + str(max_armor)
	
	var style_box = a_bar.get_theme_stylebox("fill")
	var ratio = float(armor) / float(max_armor)
	
	if ratio > 0.7:
		style_box.bg_color = Color("2ecc71")
	elif ratio > 0.3:
		style_box.bg_color = Color("f1c40f")
	else:
		style_box.bg_color = Color("e74c3c")

func _ready():
	h_update_bar(0)
	a_update_bar(0)
