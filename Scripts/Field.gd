class_name Field
extends RefCounted

# const card_data: BeanCardData = preload("res://Data/bean_card_data.tres")

# Index into card_data. -1 means the field is empty.
var card: BeanCard = null
var count: int = 0

func plant_bean( new_card : BeanCard ) -> bool:
	if !card:
		count += 1
		card = new_card
		return true
	elif new_card.name != card.name: #always compare names to compare cards, NOT obj reference
		push_error( "Trying to plant a mismatched bean!" )
		return false
	
	#adding to existing field
	count += 1
	return true


func harvest() -> int: #return number of coins earnt
	print("harvest calleed!")
	if card == null:
		push_error("the field is soooo empty rn")
		return 0
	var coins = 0
	print(card.beanometer)
	for payout in card.beanometer: # a payout is the key, which 
		if count >= beanometer[payout]: # value is num_beans_req
			coins = maxi(coins, payout)

	return 0
