extends Area2D

var velocity = Vector2.ZERO
var friction = 1000
var is_projectile = true
signal damage
var pop = false

# Called when the node enters the scene tree for the first time.
func _ready():
	$Pop.hide()
	$TimeToPop.start()
	$AnimatedSprite2D.play("default")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	position += velocity * delta
	if velocity.length() > (friction * delta):
			velocity -= velocity.normalized() * (friction * delta)
	else:
		velocity= Vector2.ZERO

func _on_time_to_pop_timeout():
	$AnimatedSprite2D.play("pop")
	pop = true
	$Pop.show()
	await get_tree().create_timer(0.1).timeout
	damage.emit()
	queue_free()



func _on_area_entered(area):
	if "is_enemy" in area:
		var bubble_position = position
		var enemy_position = area.position
		
		velocity = Vector2.ZERO
		var new_parent = area
		get_parent().call_deferred("remove_child", self)
		area.call_deferred("add_child", self)
		self.scale = Vector2(1, 1)
		
		position = Vector2.ZERO
		
		
