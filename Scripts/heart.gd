extends Area2D

@export var anim : AnimationPlayer
@export var audio : AudioStreamPlayer

@export var splatter : AnimatedSprite2D

@export var camera : Camera2D

func hit():
	camera.shake(7, 10.0)
	audio.pitch_scale = randf_range(0.6, 1.0)
	audio.play()
	splatter.visible = true
	splatter.play("default")
	anim.play("hitflash")
	GlobalVariables.hp -= 1


func _on_hurt_animation_finished() -> void:
	splatter.visible = false
