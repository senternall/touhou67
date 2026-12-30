extends Node2D
var bullet_scene = preload("res://scenes/Bullet.tscn")
var spin = 0.0
var cooldown = 0.0
var cooldown2 = 0.0
var cooldown3 = 0.0
var cooldown4 = 0.0
var cooldown5 = 0.0
var cooldown6 = 0.0
var cooldown7 = 0.625
var i = 0
var phase = 1
var flip = false
var turn_dir = 1.0
@onready var health_bar = $ProgressBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	match phase:
		1:
			cooldown -= delta
			cooldown2 -= delta
			if cooldown <= 0:
				spiral()
				cooldown = 0.02
			if cooldown2 <= 0:
				aimed_shot()
				cooldown2 = 0.5
		2:
			cooldown3 -= delta
			if cooldown3 <= 0:
				wall()
				cooldown3 = 0.75
			cooldown4 -= delta
			if cooldown4 <= 0:
				ring()
				cooldown4 = 1
		3:
			cooldown5 -= delta
			if cooldown5 <= 0:
				flower()
				cooldown5 = 0.45
			cooldown6 -= delta
			if cooldown6 <= 0:
				wall2()
				cooldown6 = 1.25
			cooldown7 -= delta
			if cooldown7 <= 0:
				wall3()
				cooldown7 = 1.25
			cooldown -= delta
			cooldown2 -= delta
			if cooldown <= 0:
				spiral()
				cooldown = 0.05
func _draw() -> void:
	draw_circle(Vector2.ZERO, 17.5, Color.BLUE)
func make_bullet(pos, direction, color = Color.RED, radius = 7.5, speed = 200, turn = 0.0):
	var bullet = bullet_scene.instantiate()
	bullet.add_to_group("bullet")
	bullet.position = pos
	bullet.velocity = direction * speed
	bullet.radius = radius
	bullet.color = color
	get_parent().add_child(bullet)
	return bullet

func spiral() -> void:
	var angle = TAU * i / 20 + spin
	make_bullet(position, Vector2.DOWN.rotated(angle),Color.RED, 10)

	i += 1
	if i == 20:
		i = 0
		spin += deg_to_rad(10)
func aimed_shot() -> void:
	var player = get_tree().get_first_node_in_group("player")
	make_bullet(position, position.direction_to(player.position), Color.DARK_RED, 15)
func hit() -> void:
	health_bar.value -= 1
	if health_bar.value <= 0:
		if phase < 3:
			get_tree().call_group("bullet", "queue_free")
			health_bar.value = 1000
			phase += 1
		else:
			get_tree().change_scene_to_file("res://scenes/menu.tscn")
func ring() -> void:
	var offset = randf_range(0.0, TAU)
	for n in 30:
		var angle = TAU * n / 30 + offset
		make_bullet(position, Vector2.DOWN.rotated(angle),Color.RED, 10, 300)

func wall() -> void:
	var offset = 20.0
	if flip:
		offset = 0.0
	flip = not flip

	for n in 26:
		make_bullet(Vector2(offset + n * 60, 5), Vector2.DOWN,Color.RED, 12.5)
func flower() -> void:
	for n in 36:
		var angle = TAU * n / 36
		var b = make_bullet(position, Vector2.DOWN.rotated(angle), Color.RED, 10, 220)
		b.turn = 0.3 * turn_dir
	turn_dir *= -1
func wall2() -> void:

	for n in 16:
		make_bullet(Vector2(5, n * 50), Vector2.RIGHT, Color.RED, 9, 120)
func wall3() -> void:

	for n in 16:
		make_bullet(Vector2(get_viewport_rect().size.x - 5, 20 + n * 50), Vector2.LEFT, Color.RED, 9,120)
