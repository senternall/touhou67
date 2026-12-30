extends Node2D
var speed = 200
var velocity = Vector2(0, speed)
var color = Color.RED
var radius = 7.5
var turn = 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var player = get_tree().get_first_node_in_group("player")
	if position.distance_to(player.position) < radius + 5:
		player.hit()
		queue_free()
	velocity = velocity.rotated(turn * delta)
	position += velocity * delta
	if not get_viewport_rect().has_point(position):
		queue_free()
func _draw() -> void:
	draw_circle(Vector2.ZERO, radius, color)
