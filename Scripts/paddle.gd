extends CharacterBody2D

#@export var speed = 200

var angular_velocity := 6.3
var radius := 30
@onready var pivot := get_viewport_rect().size / 2.0
var angle := 0.0



func _physics_process(delta):
	var dir = Input.get_axis("left", "right")
	angle += dir * angular_velocity * delta
	look_at(pivot)
	self.global_position = pivot + Vector2(radius, 0).rotated(angle)


func dmg(n : float):
	GlobalVariables.health -= n
