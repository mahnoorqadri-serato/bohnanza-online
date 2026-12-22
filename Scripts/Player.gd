class_name Player
extends RefCounted

const MAX_FIELDS: int = 3

var id: int
var hand: Hand
var fields: Array[Field] = []

signal turn_started(player_index: int)
signal plant_bean
signal hand_changed
signal fields_changed(fields : Array[Field])

func _init(player_id, field_count: int = 2) -> void:
	id = player_id
	hand = Hand.new()
	for _i in clampi(field_count, 0, MAX_FIELDS):
		fields.append(Field.new())
		
	connect("turn_started", on_turn_started)

func on_bean_planted() -> void:
	var card : BeanCard = hand.get_top_card() #just to check the type
	# if we have a matching field, we plant it
	for i in fields.size():
		if !fields[i].card or card.name == fields[i].card.name:
			print("PLANTING BEAN INTO FIELD!")
			var plant_successful : bool = fields[i].plant_bean(hand.dequeue()) #this actually pops it
			#we should not fail the plant above, but if we do we have lost a card. really need to fix this mess
			if !plant_successful:
				push_error("just did an invalid plant. oops")
			hand_changed.emit(hand) #redraw hand 
			break
	
	fields_changed.emit(fields)
	return

func add_field() -> void:
	if fields.size() >= MAX_FIELDS:
		return
	fields.append(Field.new())

func harvest_field( index: int ) -> void:
	# ideally have a long press or something trigger this because you can still harvest and earn 0 coings, but unless I want to 
	# put in an undo this is destructive
	print( fields[index] )
	fields[index].harvest()

func print_fields() -> String:
	var names: Array[String] = []
	for field in fields:
		if field.card == null:
			names.append("empty")
		else:
			names.append(field.card.name)
	return "[" + ", ".join(names) + "]"
		
func on_turn_started() -> void:
	print("Player %d's turn" % id)
	return
