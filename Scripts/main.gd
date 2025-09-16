extends Node

@export var mob_scene: PackedScene
var bar_active
var score = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	bar_active = false
	$Player/bar_soap.hide()
	$Player/bar_soap.active = false
	$Player/GelSoap.show()
	$Player/GelSoap.active = true
	$CanvasLayer/Label2.hide()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("switch"):
		if bar_active:
			$Player/bar_soap.hide()
			$Player/bar_soap.active = false
			$Player/GelSoap.show()
			$Player/GelSoap.active = true
			bar_active = false
		else:
			$Player/bar_soap.show()
			$Player/bar_soap.active = true
			$Player/GelSoap.hide()
			$Player/GelSoap.active = false
			bar_active = true

func _on_mob_timer_timeout():
	var mob = mob_scene.instantiate()
	
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	mob.position = mob_spawn_location.position
	
	mob.player = $Player
	add_child(mob)

func _on_player_died():
	$Player.hide()
	$Player.queue_free()
	$CanvasLayer/Timer.stop()
	$MobTimer.stop()
	$CanvasLayer/Label2.show()

func _on_timer_timeout():
	score += 1
	$CanvasLayer/Label.text = str(score)
