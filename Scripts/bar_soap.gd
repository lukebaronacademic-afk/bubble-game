extends Area2D

var bubble_path = preload("res://Scenes/gel_bubble.tscn")
var can_fire = true
var active

func spawn_bubbles(velocity):
	var bubble = bubble_path.instantiate()
	bubble.friction = 2000
	bubble.velocity = velocity
	bubble.position = global_position
	get_parent().add_sibling(bubble)
	
	bubble = bubble_path.instantiate()
	bubble.friction = 2000
	var rand_x = randi_range(-20,20)
	var rand_y = randi_range(-20,20)
	bubble.velocity = velocity + Vector2(rand_x, rand_y)
	bubble.position = global_position
	get_parent().add_sibling(bubble)
	
	bubble = bubble_path.instantiate()
	bubble.friction = 2000
	rand_x = randi_range(-20,20)
	rand_y = randi_range(-20,20)
	bubble.velocity = velocity + Vector2(rand_x, rand_y)
	bubble.position = global_position
	get_parent().add_sibling(bubble)
	
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if active:
		if can_fire:
			var bubble = bubble_path.instantiate()
			if Input.is_action_pressed("shoot_down"):
				spawn_bubbles(Vector2(0, 1500))
				can_fire = false
				$Cooldown.start()
			if Input.is_action_pressed("shoot_left"):
				spawn_bubbles(Vector2(-1500, 0))
				can_fire = false
				$Cooldown.start()
			if Input.is_action_pressed("shoot_right"):
				spawn_bubbles(Vector2(1500, 0))
				can_fire = false
				$Cooldown.start()
			if Input.is_action_pressed("shoot_up"):
				spawn_bubbles(Vector2(0, -1500))
				can_fire = false
				$Cooldown.start()


func _on_cooldown_timeout():
	can_fire = true
