class_name HealthBarUi
extends HBoxContainer

const HEALTH_COLORS: Dictionary[String, Color] = {
	"danger": Color("#cc0000"),
	"middle": Color("#ff9900"),
	"good": Color("#33cc33")
}

@export_range(0.0, 1.0, 0.01) var level_low: float = 0.3
@export_range(0.0, 1.0, 0.01) var level_middle: float = 0.5


@onready var health_bar: HealthBar = $HealthBar


func _ready() -> void:
	health_bar.depleted.connect(_on_health_depleted)
	health_bar.value_changed.connect(_on_health_bar_value_changed)
	set_bar_color()

func set_bar_color() -> void:
	if health_bar.ratio <= level_low:
		modulate = HEALTH_COLORS["danger"]
	elif health_bar.ratio <= level_middle:
		modulate = HEALTH_COLORS["middle"]
	else:
		modulate = HEALTH_COLORS["good"]

func _on_health_bar_value_changed(_new_value: float) -> void:
	set_bar_color()

func _on_health_depleted() -> void:
	queue_free()
