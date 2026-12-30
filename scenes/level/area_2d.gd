extends Area2D


@onready var label: Label = $Label


func _on_area_entered(area: Area2D) -> void:
	label.text = "Area entered: %s" % area.name
	print("right area: %s" % area.name, "Collision Layer:", area.collision_layer, "Collision Mask:", area.collision_mask)
