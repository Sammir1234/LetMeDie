extends Node2D

@onready var narrator_ui: CanvasLayer = $NarratorUI
@onready var message_label: Label = $NarratorUI/Panel/Label
@onready var music:  AudioStreamPlayer = $AudioStreamPlayer
@onready var hand: Sprite2D = $NarratorHand

var default_hand_position: Vector2 = Vector2(3000, 300)

func _ready() -> void:
	music.play()
	hand.position = default_hand_position
