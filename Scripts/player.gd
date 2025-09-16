extends Area2D
signal died

@export var acceleration = 100
@export var friction = 5000
@export var max_speed = 700

var health = 3
var screen_size
var velocity = Vector2.ZERO
@onready var hearts = [$HUD/HeartsContainer/HeartGui, $HUD/HeartsContainer/HeartGui2, $HUD/HeartsContainer/HeartGui3]
# Called when the node enters the scene tree for the first time.
func _ready():
	screen_size = Vector2(4000,4000)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var moving = false
	if Input.is_action_pressed("move_right"):
		velocity.x += acceleration
		moving = true
	if Input.is_action_pressed("move_down"):
		velocity.y += acceleration
		moving = true
	if Input.is_action_pressed("move_left"):
		velocity.x -= acceleration
		moving = true
	if Input.is_action_pressed("move_up"):
		velocity.y -= acceleration
		moving = true
	
	if !moving:
		if velocity.length() > (friction * delta):
			velocity -= velocity.normalized() * (friction * delta)
		else:
			velocity= Vector2.ZERO
		$AnimatedSprite2D.play()
	else:
		velocity += velocity.normalized() * acceleration * delta
		velocity = velocity.limit_length(max_speed)
		$AnimatedSprite2D.stop()
	
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)



func _on_area_entered(area):
	if "is_enemy" in area:
		health -= 1
		hearts[health].hide()
		if health <= 0:
			died.emit()
