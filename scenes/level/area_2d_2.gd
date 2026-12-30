extends Area2D


@onready var label_2: Label = $Label2


func _on_area_entered(area: Area2D) -> void:
	label_2.text = "Area entered: %s" % area.name
	print("left area: %s" % area.name, "Collision Layer:", area.collision_layer, "Collision Mask:", area.collision_mask)
