extends CharacterBody2D

# Enemy settings
var speed = 250.0  # Slightly faster than player normal speed (200)
var damage = 1
var attack_cooldown = 1.0
var can_attack = true

var player = null

func _ready():
	add_to_group("enemies")
	# Find player
	await get_tree().process_frame
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	# Only move if player exists AND is moving
	if player and player.is_moving():
		chase_player()
	else:
		velocity = Vector2.ZERO
	
	move_and_slide()
	
	# Check collision with player
	if player:
		var distance = global_position.distance_to(player.global_position)
		if distance < 30 and can_attack:
			attack_player()

func chase_player():
	if player:
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * speed

func attack_player():
	can_attack = false
	player.take_damage(damage)
	print("Enemy attacked player!")
	
	await get_tree().create_timer(attack_cooldown).timeout
	can_attack = true

func die():
	print("Enemy died!")
	queue_free()
