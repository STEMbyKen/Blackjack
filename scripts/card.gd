class_name Card
extends Control

@export var face_texture: Texture2D
@export var back_texture: Texture2D

@onready var texture_rect: TextureRect = $CardTexture

var is_face_up = false
var value: int
var rank: String
var suit: String

func _ready() -> void:
	show_back()
	
func show_front() -> void:
	texture_rect.texture = face_texture
	is_face_up = true
	
func show_back() -> void:
	texture_rect.texture = back_texture
	is_face_up = false
	
func flip() -> void:
	if is_face_up:
		show_back()
	else:
		show_front()
