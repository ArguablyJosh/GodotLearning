extends CharacterBody2D

var speed: float = 100.0
var score: int = 0

func _physics_process(delta: float) -> void:
	velocity = Vector2(0.0, 0.0)
	
	if Input.is_key_pressed(KEY_RIGHT):
		self.velocity.x += speed
	if Input.is_key_pressed(KEY_LEFT):
		self.velocity.x -= speed
	if Input.is_key_pressed(KEY_UP):
		self.velocity.y -= speed
	if Input.is_key_pressed(KEY_DOWN):
		self.velocity.y += speed
	
	move_and_slide()

func add_score(point_gain: int) -> void:
	score += point_gain
	if score >= 100:
		print("You win!")
