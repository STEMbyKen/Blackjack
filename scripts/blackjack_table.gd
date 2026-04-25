extends Control

@export var card_scene: PackedScene
@export var card_back: Texture2D

@onready var player_hand: HBoxContainer = %PlayerHand
@onready var dealer_hand: HBoxContainer = %DealerHand
@onready var deck_position: Control = %Deck
@onready var result_label: Label = %ResultsLabel

var deck: Deck

func _ready() -> void:
	deck = Deck.new()
	start_round()
	
func _create_card(data: Dictionary) -> Card:
	var card: Card = card_scene.instantiate()
	
	var path := "res://assets/cards/%s_%s.png" % [data.rank, data.suit]
	var texture := load(path)
	
	card.face_texture = texture
	card.back_texture = card_back
	card.value = data.value
	card.rank = data.rank
	card.suit = data.suit
	
	#card.show_back()
	return card
	
func deal_card(target_hand: HBoxContainer, face_up: bool) -> void:
	var data = deck.draw()
	var card = _create_card(data)
	
	add_child(card)
	card.global_position = deck_position.global_position
	
	var tween = create_tween()
	var target_position = target_hand.global_position + Vector2(20 * target_hand.cards.size(), 0)

	tween.tween_property(card, "global_position", target_position, 0.3)
	
	tween.tween_callback(func():
		card.reparent(target_hand) 
		target_hand.add_card(card)
		card.position = Vector2.ZERO

		if face_up:
			card.show_front()
		else:
			card.show_back()
	)	
	
func start_round() -> void:
	player_hand.clear()
	dealer_hand.clear()
	result_label.text = ""
	
	# Player gets 2
	deal_card(player_hand, true)
	deal_card(player_hand, true)
	
	# Dealer gets 2 (one face down)
	deal_card(dealer_hand, true)
	deal_card(dealer_hand, false)

func _on_hit_pressed() -> void:
	deal_card(player_hand, true)
	
	if player_hand.get_value() > 21:
		end_round("Player Busts!")

func _on_stand_pressed() -> void:
	play_dealer()
	
func play_dealer() -> void:
	# Reveal face-down cards
	for c in dealer_hand.cards:
		if not c.is_face_up:
			c.show_front()
	
	while dealer_hand.get_value() < 17:
		await get_tree().create_timer(0.5).timeout
		deal_card(dealer_hand, true)
		
	decide_winner()
	
func decide_winner() -> void:
	# TODO: These names need to be changed playerScore, dealerScore
	var player = player_hand.get_value()
	var dealer = dealer_hand.get_value()

	if dealer > 21:
		end_round("Dealer Busts! YOU WIN!")
	elif player > dealer:
		end_round("YOU WIN!")
	elif dealer > player:
		end_round("Dealer Wins!")
	else:
		end_round("Push!")

func end_round(text: String) -> void:
	result_label.text = text
