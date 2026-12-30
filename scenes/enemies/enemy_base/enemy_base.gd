class_name EnemyBase
extends CharacterBody2D


enum EnemyState {
	IDLE, WALKING, RUNNING, HURT, STUNNED
}


const GROUP_NAME: String = "Enemy"

const ANIMATIONS: Dictionary[EnemyState, StringName] = {
	EnemyState.IDLE: &"idle",
	EnemyState.WALKING: &"walking",
	EnemyState.RUNNING: &"running",
	EnemyState.HURT: &"hurt",
	EnemyState.STUNNED: &"stunned"
}

const SPEED: Dictionary[EnemyState, float] = {
	EnemyState.WALKING: 50.0,
	EnemyState.RUNNING: 80.0,
}


var _player_reference: Player
var _state: EnemyState = EnemyState.IDLE


@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D


func _ready() -> void:
	print("Enemy ready")
	animation_player.play(ANIMATIONS[_state])
	
	_player_reference = get_tree().get_first_node_in_group("Player")
	print("Player reference: ", _player_reference)
	if not _player_reference:
		queue_free()
		return

func _physics_process(_delta: float) -> void:
	print("Physics processing")
	if _state in [EnemyState.HURT, EnemyState.STUNNED]:
		return

	update_raycast()
	detect_player()

	if _state in [EnemyState.WALKING, EnemyState.RUNNING]:
		enemy_movement()

func _enter_tree() -> void:
	print("Enemy entered tree")
	add_to_group(GROUP_NAME)

func can_see_player() -> bool:
	return ray_cast_2d.get_collider() is Player

func detect_player() -> void:
	print("Detecting player: ", ray_cast_2d.get_collider())
	
	if can_see_player():
		change_state(EnemyState.RUNNING)
	elif _state == EnemyState.RUNNING:
		change_state(EnemyState.WALKING)

func update_raycast() -> void:
	ray_cast_2d.look_at(_player_reference.global_position)
	ray_cast_2d.force_raycast_update()

func enemy_movement() -> void:
	var direction: Vector2 = global_position.direction_to(_player_reference.global_position)
	velocity = direction * SPEED[_state]
	move_and_slide()

func change_state(new_state: EnemyState) -> void:
	if new_state == _state:
		return

	_state = new_state
	print("Enemy state: ", EnemyState.keys()[_state])
	
	match _state:
		EnemyState.IDLE, EnemyState.HURT, EnemyState.STUNNED:
			velocity = Vector2.ZERO

	animation_player.play(ANIMATIONS[_state])
