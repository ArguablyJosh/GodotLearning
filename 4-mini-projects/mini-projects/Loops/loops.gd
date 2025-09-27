extends Node2D

@export var spawn_count : int = 200

var star_scene : PackedScene = preload("res://Loops/star.tscn")

func _ready():
	for i in spawn_count:
		var star = star_scene.instantiate()
		var rand_x = randf_range(-280, 280)
		var rand_y = randf_range(-150, 150)
		var rand_scale = randf_range(0.5, 1.0)
		
		add_child(star)
		
		star.position.x	 = rand_x
		star.position.y = rand_y
		star.scale.x = rand_scale
		star.scale.y = rand_scale
	
