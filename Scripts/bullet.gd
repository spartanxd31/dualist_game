extends Area2D

@export var speed = 200 
@export var damage = 25

var direction:Vector2

func _ready():
	await get_tree().create_timer(3).timeout
	queue_free()

func set_direction(bulletDirection):
	direction = bulletDirection
	rotation_degrees = rad_to_deg(global_position.angle_to_point(global_position+direction))

func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta


func _on_body_entered(body: Node2D) -> void:
		if body.is_in_group("enemies"):
			body.get_damage(damage)
			queue_free()
