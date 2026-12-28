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


@export var speed: float = 300.0


var _state: PlayerState = PlayerState.Idle


@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_2d: Sprite2D = $Sprite2D


func _ready() -> void:
	animation_player.play(ANIMATIONS[_state])

func _physics_process(delta: float) -> void:
	handle_movement(delta)
	move_and_slide()

func handle_movement(_delta: float) -> void:
	var input_vector: Vector2 = Input.get_vector(
			"ui_left", "ui_right", "ui_up", "ui_down"
	)

	velocity = input_vector * speed

	if not input_vector.is_zero_approx():
		change_state(PlayerState.Walking)
	else:
		change_state(PlayerState.Idle)

	if not is_zero_approx(input_vector.x):
		sprite_2d.flip_h = input_vector.x < 0

func change_state(new_state: PlayerState) -> void:
	if _state == new_state:
		return

	_state = new_state
	animation_player.play(ANIMATIONS[_state])