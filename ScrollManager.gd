extends VBoxContainer

@onready var inventory_list = $InventorySection/InventoryList
@onready var inventory_toggle = $InventorySection/InventoryToggle

@onready var stash_list = $StashSection/StashList
@onready var stash_toggle = $StashSection/StashToggle

@onready var anim_player_inv = $InventorySection/InventoryOpen
@onready var anim_player_stash = $StashSection/StashOpen

var icon_down = preload("res://assets/down_arrow.svg")
var icon_up = preload("res://assets/up_arrow.svg")

var is_expanded_inv = false
var is_expanded_stash = false

func _ready():
	# Start closed
	inventory_toggle.icon = icon_down
	inventory_toggle.pressed.connect(_on_inventory_toggle_pressed)

	stash_toggle.icon = icon_down
	stash_toggle.pressed.connect(_on_stash_toggle_pressed)

func _on_inventory_toggle_pressed():
	is_expanded_inv = !is_expanded_inv
	
	if is_expanded_inv:
		# Using the variable name anim_player_inv defined at the top
		anim_player_inv.play("toggle_inv")
		inventory_toggle.icon = icon_up
	else:
		anim_player_inv.play_backwards("toggle_inv")
		inventory_toggle.icon = icon_down

func _on_stash_toggle_pressed():
	is_expanded_stash = !is_expanded_stash
	
	if is_expanded_stash:
		# Using the variable name anim_player_stash defined at the top
		anim_player_stash.play("stash_toggle")
		stash_toggle.icon = icon_up
	else:
		anim_player_stash.play_backwards("stash_toggle")
		stash_toggle.icon = icon_down
