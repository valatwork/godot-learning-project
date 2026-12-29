class_name Player
extends CharacterBody2D


enum PlayerState { 
	Idle, Walking, Running, Jumping, Attacking, Hurt, Dead
}


const ANIMATIONS: Dictionary[PlayerState, StringName] = {
	PlayerState.Idle: &"idle",
	PlayerState.Walking: &"walk",
	PlayerState.Running: &"run",
	PlayerState.Jumping: &"jump",
	PlayerState.Attacking: &"attack",
	PlayerState.Hurt: &"hurt",
	PlayerState.Dead: &"death"
}

@export_group("Movement")
@export var walking_speed: float = 150.0
@export var running_speed: float = 300.0


var _state: PlayerState = PlayerState.Idle
var _current_speed: float
var _speed_multiplier: float = 1.0


@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_2d: Sprite2D = $Sprite2D


func _ready() -> void:
	animation_player.play(ANIMATIONS[_state])

func _physics_process(_delta: float) -> void:
	player_movement()
	move_and_slide()

func player_movement() -> void:
	if _state == PlayerState.Hurt:
		return
	var input_vector: Vector2 = Input.get_vector(
			"move_left", "move_right", "move_up", "move_down"
	)

	if input_vector == Vector2.ZERO:
		velocity = Vector2.ZERO
		change_state(PlayerState.Idle)
		return
	
	if Input.is_action_pressed("run"):
		player_running()
	else:
		player_walking()
	
	velocity = input_vector * _current_speed

	if not is_zero_approx(input_vector.x):
		sprite_2d.flip_h = input_vector.x < 0


func player_walking() -> void:
	_current_speed = walking_speed * _speed_multiplier
	change_state(PlayerState.Walking)

func player_running() -> void:
	_current_speed = running_speed * _speed_multiplier
	change_state(PlayerState.Running)

func change_state(new_state: PlayerState) -> void:
	if _state == new_state:
		return

	_state = new_state
	
	match _state:
		PlayerState.Idle:
			pass
		PlayerState.Walking:
			pass
		PlayerState.Running:
			pass
		PlayerState.Jumping:
			pass
		PlayerState.Attacking:
			pass
		PlayerState.Hurt:
			pass
		PlayerState.Dead:
			pass

	animation_player.play(ANIMATIONS[_state])