class_name DebugUi
extends Control


@onready var player_state: Label = $PlayerState


func _process(_delta: float) -> void:
	if not get_tree().has_group("Player"):
		return
	
	var player: Node = get_tree().get_nodes_in_group("Player")[0]
	player_state.text = str(player.PlayerState.keys()[player._state])