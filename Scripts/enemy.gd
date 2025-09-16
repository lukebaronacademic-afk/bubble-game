extends Area2D

var speed = 300
var is_enemy = true
@export var player: Area2D
var velocity
var health
var pop
signal killed

# Called when the node enters the scene tree for the first time.
func _ready():
	health = 6


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if "position" in player:
		velocity = position.direction_to(player.position) * speed
		position += velocity * delta
		if health <= 0:
			pop = true
			killed.emit()
			queue_free()



func _on_area_exited(area):
	if "pop" in area:
		if area.pop:
			health -= 1
