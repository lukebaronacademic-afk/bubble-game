extends Area2D

var bubble_path = preload("res://Scenes/gel_bubble.tscn")
var can_fire = true
var active

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if active:
		if can_fire:
			var bubble = bubble_path.instantiate()
			if Input.is_action_pressed("shoot_down"):
				bubble.velocity = Vector2(0, 1200)
				bubble.position = global_position
				get_parent().add_sibling(bubble)
				can_fire = false
				$Cooldown.start()
			if Input.is_action_pressed("shoot_left"):
				bubble.velocity = Vector2(-1200, 0)
				bubble.position = global_position
				get_parent().add_sibling(bubble)
				can_fire = false
				$Cooldown.start()
			if Input.is_action_pressed("shoot_right"):
				bubble.velocity = Vector2(1200, 0)
				bubble.position = global_position
				get_parent().add_sibling(bubble)
				can_fire = false
				$Cooldown.start()
			if Input.is_action_pressed("shoot_up"):
				bubble.velocity = Vector2(0, -1200)
				bubble.position = global_position
				get_parent().add_sibling(bubble)
				can_fire = false
				$Cooldown.start()


func _on_cooldown_timeout():
	can_fire = true
