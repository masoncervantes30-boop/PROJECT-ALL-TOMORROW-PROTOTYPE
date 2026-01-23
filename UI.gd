extends CanvasLayer

@onready var health_container = $HealthBar/HealthContainer

func _ready():
	var player = get_tree().get_first_node_in_group("player")
	if player:
		player.health_changed.connect(_on_player_health_changed)
		_on_player_health_changed(player.current_health)

func _on_player_health_changed(new_health):
	# Update health hearts
	for i in range(health_container.get_child_count()):
		var heart = health_container.get_child(i)
		if i < new_health:
			heart.modulate = Color.RED
		else:
			heart.modulate = Color(0.3, 0.3, 0.3)  # Gray out
