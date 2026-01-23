extends CharacterBody2D

# Movement settings
var normal_speed = 200.0
var sprint_speed = 400.0
var current_speed = normal_speed

# Health system
var max_health = 4
var current_health = 4

# Weapon settings
var weapon_range = 80.0
var can_attack = true
var attack_cooldown = 0.3

signal health_changed(new_health)
signal player_died

func _ready():
	emit_signal("health_changed", current_health)

func _physics_process(delta):
	# Check if shift is pressed for sprinting
	if Input.is_action_pressed("ui_shift"):
		current_speed = sprint_speed
	else:
		current_speed = normal_speed
	
	# Get input direction
	var direction = Vector2.ZERO
	
	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1
	
	# Normalize diagonal movement
	if direction.length() > 0:
		direction = direction.normalized()
	
	# Set velocity and move
	velocity = direction * current_speed
	move_and_slide()
	
	# Attack with spacebar
	if Input.is_action_just_pressed("ui_accept") and can_attack:
		attack()

func attack():
	can_attack = false
	print("ATTACK!")
	
	# Find nearby enemies
	var enemies = get_tree().get_nodes_in_group("enemies")
	for enemy in enemies:
		var distance = global_position.distance_to(enemy.global_position)
		if distance <= weapon_range:
			enemy.die()
	
	# Cooldown
	await get_tree().create_timer(attack_cooldown).timeout
	can_attack = true

func take_damage(amount):
	current_health -= amount
	emit_signal("health_changed", current_health)
	print("Player health: ", current_health)
	
	if current_health <= 0:
		die()

func die():
	emit_signal("player_died")
	print("PLAYER DIED!")
	get_tree().reload_current_scene()

func is_moving():
	return velocity.length() > 0
