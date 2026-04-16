extends CharacterBody2D


enum COW_STATE {IDLE, WALK}

@export var move_speed: float = 20
@export var idle_time: float = 5
@export var walk_time: float = 2

@onready var animation_tree = $AnimationTree
@onready var move_state = animation_tree.get("parameters/playback")
@onready var sprite = $Sprite2D
@onready var timer = $Timer

var move_direction: Vector2 = Vector2.ZERO
var current_state: COW_STATE = COW_STATE.IDLE


func _ready():
	switch_move_state()


func _physics_process(_delta):
	if current_state == COW_STATE.WALK:
		velocity = move_speed * move_direction
		move_and_slide()


func rand_move_direction():
	move_direction = Vector2(
		randi_range(-1, 1),
		randi_range(-1, 1)
	)
	
	if move_direction.x < 0:
		sprite.flip_h = true
	elif move_direction.x > 0:
		sprite.flip_h = false


func switch_move_state():
	if current_state == COW_STATE.IDLE:
		rand_move_direction()
		if move_direction != Vector2.ZERO:
			move_state.travel("Walk")
			current_state = COW_STATE.WALK
		timer.start(randf_range(0, walk_time))
	else:
		move_state.travel("Idle")
		current_state = COW_STATE.IDLE
		timer.start(randf_range(0, idle_time))


func _on_timer_timeout():
	switch_move_state()
