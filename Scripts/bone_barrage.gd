extends Area2D

@export var anim : AnimationPlayer

@onready var is_blocking := false
@onready var is_hit := false


func _ready() -> void:
	var camera = get_tree().get_first_node_in_group("Camera")
	camera.shake(10.0, 1.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if anim.current_animation_position >= 0.6 and !is_blocking:
		get_tree().get_first_node_in_group("Core").hit()
		is_hit = true
		is_blocking = true


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if get_tree().get_nodes_in_group("Boss").size() > 0:
		get_tree().get_first_node_in_group("Boss").reset()
	self.queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and !is_hit:
		is_blocking = true
		if anim.get_current_animation_position() >= 0.6 and anim.get_current_animation_position() <= 0.84:
			get_tree().get_first_node_in_group("Core").hit()


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player") and !is_hit:
		is_blocking = false
