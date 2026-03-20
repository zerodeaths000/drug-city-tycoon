extends Control

@onready var main_display = $MainLayout
@onready var stash_button = $MainLayout/CenterContainer/ButtonGrid/StashButton
@onready var inventory_screen = $InventoryScreen

func _ready():
	# Start with everything normal, Inventory hidden
	inventory_screen.visible = false
	main_display.visible = true
	stash_button.pressed.connect(_on_stash_button_pressed)

func _on_stash_button_pressed():
	# Hide the main UI chunks
	main_display.visible = false
	
	# Show the full InventoryScreen
	inventory_screen.visible = true