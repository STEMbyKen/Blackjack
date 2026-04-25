class_name Hand
extends HBoxContainer

signal card_added(card: Card)

var cards: Array[Card] = []

func add_card(card: Card) -> void:
	cards.append(card)
	add_child(card)
	emit_signal("card_added", card)
	
func clear() -> void:
	for c in cards:
		c.queue_free()
	cards.clear()
	
func get_value() -> int:
	var total := 0
	var aces := 0
	
	for c in cards:
		total += c.value
		if c.rank == "1":
			aces += 1
	
	while total > 21 and aces > 0:
		total -= 10
		aces -= 1
		
	return total
