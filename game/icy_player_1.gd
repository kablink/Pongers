extends StaticBody2D

var win_height : int #window height
var p_height : int #paddle height

var velocity_y := 0.0

@export var accel := 700.0     # how quickly it speeds up (lower = more sluggish)
@export var friction := 250.0  # how quickly it slows down (lower = more slippery)

func _ready() -> void:
	win_height = get_viewport_rect().size.y
	p_height = $ColorRect.get_size().y

func _process(delta: float) -> void:
	var max_speed = get_parent().PADDLE_SPEED
	var dir := Input.get_axis("ui_up", "ui_down")  # -1 up, 1 down, 0 none

	if dir != 0:
		# speed up toward the direction being held
		velocity_y = move_toward(velocity_y, dir * max_speed, accel * delta)
	else:
		# no key held: glide to a stop slowly
		velocity_y = move_toward(velocity_y, 0.0, friction * delta)

	position.y += velocity_y * delta

	#limit paddle movement to window
	position.y = clamp(position.y, p_height / 2, win_height - p_height / 2)

	# stop sliding when it hits the top or bottom
	if position.y <= p_height / 2 or position.y >= win_height - p_height / 2:
		velocity_y = 0.0
