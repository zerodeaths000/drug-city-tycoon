extends GridContainer

@onready var DealButton = $DealButton
@onready var SourceButton = $SourceButton
@onready var PropertiesButton = $PropertiesButton
@onready var ShopButton = $ShopButton
@onready var TravelButton = $TravelButton
@onready var StashButton = $StashButton

func _ready():
	DealButton.pressed.connect(_on_deal_pressed)
	SourceButton.pressed.connect(_on_source_pressed)

func _on_deal_pressed():
	%Header.h_update_bar(-25)

func _on_source_pressed():
	%Header.h_update_bar(25)
