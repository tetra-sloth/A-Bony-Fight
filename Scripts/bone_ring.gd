extends Area2D

@export var audio: AudioStreamPlayer

@export var anim : AnimationPlayer
@onready var camera = get_tree().get_first_node_in_group("Camera")

@onready var tween : Tween

@onready var has_hit := false

const audio1 := preload("res://Audio/ring.wav")
const audio2 := preload("res://Audio/ring2.wav")

func _ready() -> void:
	audio.stream = audio1
	self.scale = Vector2(0.8, 0.8) #for some reason it doesnt work unless manually set
	tween = get_tree().create_tween()
	self.rotation = randi_range(-360, 360)
	tween.tween_property(self, "scale", Vector2(0.3, 0.3), 1.3).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_CUBIC)
	audio.play()
	await tween.finished
	if get_tree().get_nodes_in_group("Boss").size() > 0:
		get_tree().get_first_node_in_group("Boss").reset()
	self.queue_free()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if get_tree().get_nodes_in_group("Boss").size() > 0:
		get_tree().get_first_node_in_group("Boss").reset()
	self.queue_free()


func _on_body_entered(body: Node2D) -> void:
	if has_hit:
		return
	if body.is_in_group("Player"):
		has_hit = true
		$CollisionPolygon2D.disabled = true
		camera.shake(4.0, 10.0)
		audio.stream = audio2
		audio.play()
		anim.play("hitflash")
		tween.kill()
		await anim.animation_finished
		get_tree().get_first_node_in_group("Core").hit()
		if get_tree().get_nodes_in_group("Boss").size() > 0:
			get_tree().get_first_node_in_group("Boss").reset()
		self.queue_free()


func _on_timer_timeout() -> void:
	# get_tree().get_first_node_in_group("Boss").reset()
	# self.queue_free()
	pass
