class_name Model

extends Resource

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

@export var player_count: int = 0:
	set(value):
		player_count = value
		changed.emit()

var players: Array[Hand]

func create_player() -> void:
	var hand: Hand = Hand.new()
	players.append(hand)
