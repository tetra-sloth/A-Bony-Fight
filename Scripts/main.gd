extends Node2D

@export var health_bar : TextureProgressBar
@export var anim : AnimationPlayer

@export var boss : Area2D

@onready var lost := false
@onready var won := false

@export var try_count : RichTextLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	health_bar.value = GlobalVariables.health
	if GlobalVariables.hp <= 0:
		if is_instance_valid(boss):
			boss.queue_free()
			lose()
			
	if lost:
		if Input.is_action_just_pressed("restart"):
			GlobalVariables.loss_win = false
			GlobalVariables.health = 300.0
			GlobalVariables.hp = 3
			get_tree().change_scene_to_file("res://Scenes/main.tscn")

	if won:
		if Input.is_action_just_pressed("ui_accept"):
			get_tree().change_scene_to_file("res://Scenes/credits.tscn")
			


func win():
	won = true
	try_count.text = "[pulse freq=1.0]Tries: %d[/pulse]" % GlobalVariables.tries
	anim.play("win")

func lose():
	GlobalVariables.tries += 1
	anim.play("loose")
	lost = true
