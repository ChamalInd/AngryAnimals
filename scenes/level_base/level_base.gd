extends Node

@export_group("Scenes")
@export var bird_scene: PackedScene
@export var queued_bird_scene: PackedScene

@export_group("Queue")
@export_range(2, 6, 1) var queue_size: int = 4
@export var queue_space: float = 50.0

@export_group("Scoring")
@export var two_star_score: int = 11000
@export var three_star_score: int = 12500
@export var unused_score: int = 1000
@export var level_number: int = 0

@onready var bird_spawn: Marker2D = $BirdSpawn
@onready var settle_timer: Timer = $SettleTimer
@onready var birde_cam: BirdieCam = $BirdeCam
@onready var queued_birds: Node2D = $QueuedBirds

var _score: int = 0
var _level_completed: bool = false


func _ready() -> void:
	SignalHub.bird_removed.connect(on_bird_die)
	SignalHub.point_scored.connect(on_point_earned)
	create_queue()
	

func create_queue() -> void:
	for i in range(queue_size):
		var new_queue_bird: BirdQueue = queued_bird_scene.instantiate()
		new_queue_bird.position.x = queue_space * i
		queued_birds.add_child(new_queue_bird)


func calculate_stars() -> int:
	if (_score >= three_star_score): return 3
	if (_score >= two_star_score): return 2
	return 1

func level_completed() -> void:
	var stars: int = calculate_stars()
	_score += unused_score * queued_birds.get_child_count()
	SignalHub.emit_level_completed(_score, stars, level_number)
	
	ScoreManager.record_results(level_number, _score, stars)
	
	_level_completed = true


func spawn_bird() -> void:
	if (_level_completed): return
		
	if (get_tree().get_node_count_in_group("cows") == 0):
		level_completed()
		return
	
	if (queued_birds.get_child_count() == 0):
		SignalHub.emit_level_failed()
		return
		
	queued_birds.get_child(-1).queue_free()	
	
	if (!bird_scene): return
		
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
