class_name Deck
extends RefCounted

const SUITS := ["clubs", "diamonds", "hearts", "spades"]
const RANKS := ["1","2","3","4","5","6","7","8","9","10","jack","queen","king"]

var cards: Array = []

func _init() -> void:
	reset()
	
func reset() -> void:
	cards.clear()
	
	for suit in SUITS:
		for rank in RANKS:
			cards.append({
				"rank": rank,
				"suit": suit,
				"value": _get_value(rank)
			})
	
	cards.shuffle()
	
func draw() -> Dictionary:
	if cards.is_empty():
		reset()
	return cards.pop_back()
	
# TODO: Fix this function to remove typed names and magic numbers.
func _get_value(rank: String) -> int:
	if rank in ["jack", "queen", "king"]:
		return 10
	if rank == "1":
		return 11 # Ace
	return int(rank)
