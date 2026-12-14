extends Area2D

@export var anim : AnimationPlayer
@export var audio : AudioStreamPlayer

@export var heart_sprite := AnimatedSprite2D

@export var splatter : AnimatedSprite2D

@export var camera : Camera2D


func _ready() -> void:
	heart_sprite.animation = "default"


func hit():
	camera.shake(7, 10.0)
	audio.pitch_scale = randf_range(0.6, 1.0)
	audio.play()
	splatter.visible = true
	splatter.play("default")
	anim.play("hitflash")
	if not GlobalVariables.loss_win:
		GlobalVariables.hp -= 1
	if GlobalVariables.hp == 2:
		heart_sprite.animation = "damaged"
	elif GlobalVariables.hp <= 1:
		heart_sprite.animation = "dying"



func _on_hurt_animation_finished() -> void:
	splatter.visible = false
