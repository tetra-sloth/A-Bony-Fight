extends Node2D

@export var camera : Camera2D
@export var audio : AudioStreamPlayer
@export var trigger : bool
@export var fire : bool
@export var anim : AnimatedSprite2D

const next = preload("res://Scenes/intro.tscn")

func _ready() -> void:
	trigger = false

func _process(delta: float) -> void:
	if trigger:
		trigger = false
		camera.shake(5, 40.0)
		audio.play()
		audio.pitch_scale = lerp(audio.pitch_scale, 0.8, 15.0)

	if fire:
		fire = false
		camera.shake(6.0, 10.0)
		audio.play()
		anim.play()
		camera.shake(20.0, 1.0)
	print(audio.pitch_scale)


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	await get_tree().create_timer(0.2).timeout
	get_tree().change_scene_to_packed(next)
