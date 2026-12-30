extends Node2D
var velocity = Vector2(0, -600)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var enemy = get_tree().get_first_node_in_group("enemy")
	if enemy and position.distance_to(enemy.position) < 27.5:
		enemy.hit()
		queue_free()
	position += velocity * delta
	if not get_viewport_rect().has_point(position):
		queue_free()
func _draw() -> void:
	draw_circle(Vector2.ZERO, 10, Color.YELLOW)
