class_name HealthBar
extends TextureProgressBar


signal depleted


@export var start_health: int = 100
@export var max_health: int = 100


var health_depleted: bool = false


func _ready() -> void:
	max_value = max_health
	value = start_health

func change_value(new_value: int) -> void:
	if health_depleted:
		return
	
	value += new_value
	
	if value <= 0:
		health_depleted = true
		depleted.emit()



func health_bar_damage(damage: int) -> void:
	change_value(-damage)
