iilkjfsdclass_name Controller


extends Node


@export var player_count = 3
@export var distance_from_table = 6
@export var table: Node3D
var player_prefab: PackedScene = preload("res://player/player.tscn")


var model: Model = Model.new()
#var view: View = View.new()


func _ready() -> void:
	for i in player_count:
		var player: Node = player_prefab.instantiate()
		var player_node3d: Node3D = player
		player_node3d.rotate(Vector3.UP, 2 * PI * i / player_count)
		player_node3d.translate(Vector3.BACK * distance_from_table)
		player_node3d.translate(Vector3.UP * 1)
		table.add_child(player)
		model.create_player()
