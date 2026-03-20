extends PanelContainer

var health: int = 200
var max_health: int = 200
var armor: int = 200
var max_armor: int = 200

@onready var h_bar = $HeaderContainer/HeaderPadding/RightStats/Health/HealthBar
@onready var a_bar = $HeaderContainer/HeaderPadding/RightStats/Armor/ArmorBar

var h_text_label: String = "HealthAmount"
var a_text_label: String = "ArmorAmount"

func format_number_with_commas(number: int) -> String:
	var string_number = str(number)
	var number_array = ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9"]
	var result = ""
	var count = 0

	for i in range(string_number.length() - 1, -1, -1):
		if string_number[i] in number_array:
			count += 1
			
		result = string_number[i] + result

		if count == 3:
			if i > 0 and string_number[i-1] in number_array:
				result = "," + result
			count = 0

	return result

func update_header(cash_val, black_cash_val):
	$HeaderContainer/HeaderPadding/LeftStats/Cash/CashLabel.text = ": " + format_number_with_commas(cash_val) + " [color=#00ff00]$[/color]"
	$HeaderContainer/HeaderPadding/LeftStats/BlackCash/BlackCashLabel.text = ": " + format_number_with_commas(black_cash_val) + " [color=#0f0f0f]$[/color]"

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
	style_box.bg_color = Color("#10c7b8")

func _ready():
	update_header(15000, 200000)
	h_update_bar(0)
	a_update_bar(0)
