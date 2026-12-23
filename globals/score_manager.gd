extends Node


const SCORE_PATH: String = "user://birds_score.cfg"
const LEVEL_SECTION: String = "level_%d"
const SCORE_KEY: String = "score"
const STARS_KEY: String = "stars"

var _scores: ConfigFile = ConfigFile.new()

func _ready() -> void:
	load_score()


func load_score() -> void:
	_scores.clear()
	var error: Error = _scores.load(SCORE_PATH)
	if (error != OK):
		_scores.clear()
		if (error != ERR_FILE_NOT_FOUND):
			push_warning("Could not load the file: %s" % error_string(error))


func get_level_section(level: int) -> String:
	return LEVEL_SECTION % level


func get_level_best_score(level: int) -> int:
	return int(_scores.get_value(get_level_section(level), SCORE_KEY, 0))
	

func get_level_best_stars(level: int) -> int:
	return int(_scores.get_value(get_level_section(level), STARS_KEY, 0))
	

func record_results(level_number: int, score: int, stars: int) -> void:
	var section: String = get_level_section(level_number)
	var best_score: int = maxi(get_level_best_score(level_number), score)
	var best_stars: int = maxi(get_level_best_stars(level_number), stars)
	
	_scores.set_value(section, SCORE_KEY, best_score)
	_scores.set_value(section, STARS_KEY, best_stars)
	
	var error: Error = _scores.save(SCORE_PATH)
	if (error != OK):
		push_warning("Could not save the file: %s" % error_string(error))
