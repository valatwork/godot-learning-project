class_name EnemyBase
extends CharacterBody2D


enum EnemyState {
	IDLE, WALKING, RUNNING, JUMPING, ATTACKING, HURT, STUNNED
}


const GROUP_NAME: String = "Enemy"

const ANIMATIONS: Dictionary[EnemyState, StringName] = {
	EnemyState.IDLE: &"idle",
	EnemyState.WALKING: &"walking",
	EnemyState.RUNNING: &"running",
	EnemyState.JUMPING: &"jumping",
	EnemyState.ATTACKING: &"attacking",
	EnemyState.HURT: &"hurt",
	EnemyState.STUNNED: &"stunned"
}

@export var max_health: int = 100
@export var interaction_distance: float = 40.0

@export_group("Movement")
@export var walking_speed: float = 50.0
@export var running_speed: float = 150.0
@export var jumping_speed: float = 200.0


var _player_reference: Player
var _state: EnemyState = EnemyState.IDLE


@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var speeds: Dictionary[EnemyState, float] = {
	EnemyState.WALKING: walking_speed,
	EnemyState.RUNNING: running_speed,
	EnemyState.JUMPING: jumping_speed,
}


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
	move_and_slide()

	update_raycast()
	detect_player()

	if _state in [EnemyState.WALKING, EnemyState.RUNNING]:
		enemy_movement()
		face_player()

func _enter_tree() -> void:
	print("Enemy entered tree")
	add_to_group(GROUP_NAME)

func can_see_player() -> bool:
	return ray_cast_2d.get_collider() is Player

func detect_player() -> void:
	print("Detecting player: ", ray_cast_2d.get_collider())
	
	if is_player_close():
		player_in_reach()
		return
	
	if can_see_player():
		change_state(EnemyState.RUNNING)
	elif _state == EnemyState.RUNNING:
		change_state(EnemyState.WALKING)

func update_raycast() -> void:
	ray_cast_2d.look_at(_player_reference.global_position)
	ray_cast_2d.force_raycast_update()

func face_player() -> void:
	var direction: Vector2 = global_position.direction_to(_player_reference.global_position)

	if not is_zero_approx(direction.x):
		sprite_2d.flip_h = direction.x < 0

func is_player_close() -> bool:
	var distance_to_player: float = global_position.distance_to(_player_reference.global_position)
	return distance_to_player <= interaction_distance

func player_in_reach() -> void:
	change_state(EnemyState.IDLE)

func enemy_movement() -> void:
	var direction: Vector2 = global_position.direction_to(_player_reference.global_position)
	velocity = direction * speeds[_state]

func change_state(new_state: EnemyState) -> void:
	if new_state == _state:
		return

	_state = new_state
	print("Enemy state: ", EnemyState.keys()[_state])
	
	match _state:
		EnemyState.IDLE, EnemyState.HURT, EnemyState.STUNNED:
			velocity = Vector2.ZERO

	animation_player.play(ANIMATIONS[_state])
