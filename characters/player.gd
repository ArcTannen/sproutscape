extends CharacterBody2D


@export var move_speed: float = 80
@export var start_direction: Vector2 = Vector2.DOWN

@onready var animation_tree = $AnimationTree
@onready var move_state = animation_tree.get("parameters/playback")


func _ready():
	#position = get_viewport_rect().size/2
	update_move_animation(start_direction)


func _physics_process(_delta):
	var move_input = Input.get_vector("left", "right", "up", "down")
	velocity = move_speed * move_input
	
	update_move_animation(move_input)
	move_and_slide()


func update_move_animation(move_input: Vector2):
	# only update direction if there is move input
	if move_input != Vector2.ZERO:
		animation_tree.set("parameters/Walk/blend_position", move_input)
		animation_tree.set("parameters/Idle/blend_position", move_input)
		move_state.travel("Walk")
	else:
		move_state.travel("Idle")
