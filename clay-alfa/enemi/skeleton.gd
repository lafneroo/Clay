extends CharacterBody2D

@onready var anim = $AnimatedSprite2D

var chase = false
var speed = 200
var alive = true
var attak = false
func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	var player = $"../Player"
	var direction = (player.global_position - global_position).normalized()
	if attak == false:
		if alive == true:
			if chase == true:
				velocity.x = direction.x * speed 
				anim.play("Run")
			else:
				velocity.x = 0
				anim.play("Idle")
			if velocity.y > 0:
				anim.play("fall")
	move_and_slide()
	
	
	if velocity.x < 1:
		$AnimatedSprite2D.flip_h = false
	elif velocity.x > -1:
		$AnimatedSprite2D.flip_h = true
		
	

func _on_detector_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		chase = true


func _on_detector_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		chase = false

func _on_damage_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.velocity.y -= 400
		death()


func death():
	alive = false
	anim.play("Death")
	await anim.animation_finished
	queue_free()


func _on_attak_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		attak = true
		$"../Player".health -= 40 
		await anim.animation_finished
		anim.play("target")



func _on_attak_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		attak = false
