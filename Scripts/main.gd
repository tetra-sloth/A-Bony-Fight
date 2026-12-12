extends Node2D

@export var health_bar : TextureProgressBar
@export var anim : AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	health_bar.value = GlobalVariables.health


func win():
	anim.play("win")

func lose():
	anim.play("loose")
