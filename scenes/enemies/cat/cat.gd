class_name Cat
extends EnemyBase


@onready var attack_timer: Timer = $AttackTimer
@onready var attack_sounds: AudioStreamPlayer2D = $Sounds/AttackSounds


func _ready() -> void:
	super()
	animation_player.animation_finished.connect(_on_animation_finished)


func _physics_process(delta: float) -> void:
	if _state == EnemyState.ATTACKING:
		return

	super(delta)


func player_in_reach() -> void:
	if not attack_timer.is_stopped():
		change_state(EnemyState.IDLE)
		return

	velocity = Vector2.ZERO
	face_player()
	change_state(EnemyState.ATTACKING)
	attack_timer.start()


func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name == ANIMATIONS[EnemyState.ATTACKING] and _state == EnemyState.ATTACKING:
		change_state(EnemyState.IDLE)