extends Control
@onready var boss_bar = $BossBar
@onready var enemy = $SubViewportContainer/SubViewport/Main/Enemy

@onready var player = $SubViewportContainer/SubViewport/Main/Player
@onready var lives_label = $LivesLabel

func _process(_delta: float) -> void:
	lives_label.text = "Lives: " + str(player.lives)
	boss_bar.value = enemy.health_bar.value
