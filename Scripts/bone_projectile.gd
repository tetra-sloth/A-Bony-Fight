extends Area2D

@onready var camera = get_tree().get_first_node_in_group("Camera")

@export var audio : AudioStreamPlayer

const speed := 140.0

var can_move := true

func _ready() -> void:
	camera.shake(3.0, 20.0)
	look_at(Vector2(180, 180))


func _process(delta: float) -> void:
	if can_move:
		global_position = global_position.move_toward(Vector2(180, 180), speed * delta)
	# if self.global_position == Vector2(180, 180):
	# 	get_tree().get_first_node_in_group("Core").hit()
	# 	get_tree().get_first_node_in_group("Boss").reset()
	# 	self.queue_free()



func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		camera.shake(4.0, 10.0)
		audio.pitch_scale = randf_range(0.8, 1)
		audio.play()
		can_move = false
		await get_tree().create_timer(0.1).timeout
		if get_tree().get_nodes_in_group("Boss").size() > 0:
			get_tree().get_first_node_in_group("Boss").reset()
		self.queue_free()
		


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Core"):
		get_tree().get_first_node_in_group("Core").hit()
		if get_tree().get_nodes_in_group("Boss").size() > 0:
			get_tree().get_first_node_in_group("Boss").reset()
		self.queue_free()
