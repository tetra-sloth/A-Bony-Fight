extends Node2D


@onready var next := preload("res://Scenes/tutorial.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Music.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	await get_tree().create_timer(2).timeout
	get_tree().change_scene_to_packed(next)
