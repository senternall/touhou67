extends Node2D
var negative_x = "move_left"
var positive_x = "move_right"
var negative_y = "move_up"
var positive_y = "move_down"
var speed = 200
var lives = 5
var shoot_cooldown = 0.0
var bullet_scene = preload("res://scenes/PlayerBullet.tscn")
@onready var health_bar = $"../HUD/PlayerHealth"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	shoot_cooldown -= delta
	if Input.is_key_pressed(KEY_SPACE) and shoot_cooldown <= 0:
		shoot()
		shoot_cooldown = 0.15
	var current_speed = speed
	if Input.is_key_pressed(KEY_SHIFT) == true:
		current_speed = 100
	var direction = Input.get_vector(negative_x, positive_x, negative_y, positive_y)
	position += direction * current_speed * delta
	position = position.clamp(Vector2.ZERO, get_viewport_rect().size)
func _draw() -> void:
	draw_circle(Vector2.ZERO, 15, Color.DARK_GRAY)
	draw_circle(Vector2.ZERO, 5, Color.WHITE)
func hit():
	lives -= 1
	get_tree().call_group("bullet", "queue_free")
	health_bar.value = lives
	if lives <= 0:
		get_tree().change_scene_to_file("res://scenes/menu.tscn")
func shoot():
	var bullet = bullet_scene.instantiate()
	var bullet1 = bullet_scene.instantiate()
	bullet.add_to_group("bullet")
	bullet1.add_to_group("bullet")
	bullet.velocity = Vector2.UP * bullet.velocity.length()
	bullet1.velocity = Vector2.UP * bullet.velocity.length()
	bullet.position = position
	bullet1.position = position
	bullet.position.x += 15
	bullet1.position.x -= 15
	get_parent().add_child(bullet)
	get_parent().add_child(bullet1)
