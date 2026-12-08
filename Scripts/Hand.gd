class_name Hand
extends RefCounted

# Index 0 is the front of the queue.
var cards: Array[BeanCard] = []

func enqueue(card: BeanCard) -> void:
	cards.append(card)

func dequeue() -> BeanCard:
	if cards.size() >= 1:
		return cards.pop_front()
	else:
		push_error("Tried to dequeue an empty hand!")
		return

func get_top_card() -> BeanCard:
	if cards.size() >= 1:
		return cards.front()
	else:
		push_error("No cards in hand")
		return

func print() -> String:
	var cardsInHand : Array[String] = []
	for card in cards:
		cardsInHand.append(card.name)
		
	return "[" + ", ".join(cardsInHand) + "]"
	
