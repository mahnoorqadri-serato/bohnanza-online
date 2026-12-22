extends Node2D

@onready var playerLabel: Label = $"Player/Player Label"
@onready var handLabel: Label = $"Player/Hand Label"
@onready var fieldsLabel: Label = $"Player/Fields Label"
@onready var plantButton: Button = $"Player/Plant Button"
@onready var tradeButton: Button = $"Player/Trade Button"
@onready var drawButton: Button = $"Player/Draw and End Turn Button"
@onready var harvestButton1: Button = $"Player/Harvest button1"
@onready var harvestButton2: Button = $"Player/Harvest button2"
@onready var harvestButton3: Button = $"Player/Harvest button3"

signal on_harvest_field( field_index: int )
var num_visible_fields : int = 2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	

func set_player_label(id: int) -> void:
	playerLabel.text = "Player " + str(id+1) #id is 0 indexed

func set_player_hand(hand: Hand) -> void:
	var names: Array[String] = []
	for card in hand.cards:
		names.append(card.name.substr(0, 3))
	handLabel.text = ", ".join(names)

func set_player_field_label(fields: Array[Field]) -> void:
	var out : Array[String] = []
	for field in fields:
		if field.card == null:	
			out.append("empty")
		else:
			out.append("%s(%d)" % [field.card.name, field.count])
	fieldsLabel.text = ", ".join(out)

func set_number_visible_fields(num: int) -> void:
	if num == 2:
		harvestButton3.visible = false
		num_visible_fields = num
	elif num == 3:
		harvestButton3.visible = true
		num_visible_fields = num
	else:
		push_error( "Invalid number of fields" )
	return

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
