extends Node

@export_group("Scenes")
@export var bird_scene: PackedScene
@export var queued_bird_scene: PackedScene

@export_group("Queue")
@export_range(2, 6, 1) var queue_size: int = 4
@export var queue_space: float = 50.0

@onready var bird_spawn: Marker2D = $BirdSpawn
@onready var settle_timer: Timer = $SettleTimer
@onready var birde_cam: BirdieCam = $BirdeCam
@onready var queued_birds: Node2D = $QueuedBirds

var _score: int = 0


func _ready() -> void:
	SignalHub.bird_removed.connect(on_bird_die)
	SignalHub.point_scored.connect(on_point_earned)
	create_queue()
	

func create_queue() -> void:
	for i in range(queue_size):
		var new_queue_bird: BirdQueue = queued_bird_scene.instantiate()
		new_queue_bird.position.x = queue_space * i
		queued_birds.add_child(new_queue_bird)


func spawn_bird() -> void:
	if (queued_birds.get_child_count() == 0):
		return
		
	queued_birds.get_child(-1).queue_free()	
	
	if (!bird_scene): 
		return
		
	var new_bird: AngryBird = bird_scene.instantiate()
	new_bird.position = bird_spawn.global_position
	add_child(new_bird)
	birde_cam.target = new_bird
	

func on_bird_die() -> void:
	settle_timer.start()


func _on_settle_timer_timeout() -> void:
	spawn_bird()


func _on_temp_wall_body_entered(body: Node2D) -> void:
	if (body is AngryBird):
		body.die()
	

func on_point_earned(point: int) -> void:
	_score += point
	SignalHub.emit_points_changed(_score)
