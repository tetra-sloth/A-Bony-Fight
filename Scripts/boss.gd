extends Area2D

@export var final_point : Marker2D

@export var camera : Camera2D

@export var scene_handler : Node2D

@export var left: RayCast2D
@export var right: RayCast2D
@export var up: RayCast2D
@export var down: RayCast2D

@export var audio: AudioStreamPlayer
@export var anim: AnimationPlayer

@export var collider: CollisionShape2D

@export var gun_point_no_flip : Marker2D
@export var gun_point_flip : Marker2D
@export var gun_position : Marker2D

@export var regular_position : Marker2D

@onready var actual_gun_point := gun_point_no_flip
@onready var rays := [left, right, up, down]

@onready var can_move := false

const speed := 600.0

enum States {

	Idle,
	Attacking,
	Ending

}

@onready var state := States.Idle

var boss_spawn := {}
var free_raycasts: Array[RayCast2D] = []

var ct = down

#var current_ray : Vector3

var attack_weights := {"projectile": 30000,
						"ring": 50000,
						"barrage": 60000}

func _ready() -> void:
	#finale()
	boss_spawn = {
		#left: Vector2(-360, 0),
		#right: Vector2(360, 0),
		#up: Vector2(0, -360),
		#down: Vector2(0, 360),
		left: Vector3(0, 180, 90),
		right: Vector3(360, 180, -90),
		up: Vector3(180, 0, 180),
		down: Vector3(180, 360, 0),
	}
	free_raycasts = [left, right, up, down]


func _process(delta: float) -> void:
	update_rays()
	if can_move:
		global_position = global_position.move_toward(Vector2(180, 180), speed * delta)

	# if GlobalVariables.health <= 0.0:
	# 	finale()


func move():
	self.visible = false
	var c = free_raycasts[randi_range(0, len(free_raycasts)-1)]
	#current_ray = boss_spawn[c]
	if c != ct:
		ct = c
		camera.shake(2.0, 10.0)
		self.global_position = Vector2(boss_spawn[c].x, boss_spawn[c].y)
		self.rotation = deg_to_rad(boss_spawn[c].z)
		self.visible = true
		if c == left:
			$AnimatedSprite2D.flip_v = true
			actual_gun_point = gun_point_flip
		else:
			$AnimatedSprite2D.flip_v = false
			actual_gun_point = gun_point_no_flip
		return
	else:
		move()
	
func update_rays():
	for ray in rays:
		if not ray.is_colliding() and ray not in free_raycasts:
			free_raycasts.append(ray)
		if ray.is_colliding() and ray in free_raycasts:
			free_raycasts.erase(ray)


func spawn_projectile():
	self.visible = false
	$AnimatedSprite2D.position = gun_position.position
	$AnimatedSprite2D.animation = "gun"
	$AnimatedSprite2D.rotation = deg_to_rad(90)
	$AnimatedSprite2D.scale = Vector2(0.2, 0.2)
	self.visible = true
	await get_tree().create_timer(0.1).timeout
	var bone = preload("res://Scenes/bone_projectile.tscn").instantiate()
	bone.global_position = actual_gun_point.global_position
	bone.rotation = self.rotation
	audio.play(0.0)
	GlobalVariables.health -= 10
	self.add_sibling(bone)

func bone_ring():
	self.visible = false
	set_state(States.Attacking)
	var ring = preload("res://Scenes/bone_ring.tscn").instantiate()
	ring.global_position = Vector2(180, 180)
	GlobalVariables.health -= 20
	self.add_sibling(ring)

func bone_barrage():
	$AnimatedSprite2D.flip_v = false
	self.visible = true
	set_state(States.Attacking)
	var barrage = preload("res://Scenes/bone_barrage.tscn").instantiate()
	barrage.global_position = self.global_position
	barrage.rotation = self.rotation
	# camera.shake(10.0, 1.0)
	self.add_sibling(barrage)
	await get_tree().create_timer(0.4).timeout
	GlobalVariables.health -= 30
	self.visible = false


func attack():
	set_state(States.Attacking)
	var c = randi_range(0, 60000)
	if c <= attack_weights["projectile"]:
		spawn_projectile()
	elif c <= attack_weights["ring"]:
		bone_ring()
	elif c <= attack_weights["barrage"]:
		bone_barrage()
	

func _on_timer_timeout() -> void:
	if check_state(States.Idle):
		move()
		attack()
		# move()
		# bone_ring()
	#spawn_projectile()

func finale():
	#print("hi")
	set_state(States.Ending)
	self.visible = false
	self.global_position = final_point.global_position
	# $AnimatedSprite2D.rotation = deg_to_rad(0)
	# $AnimatedSprite2D.flip_v = false
	$AnimatedSprite2D.scale = Vector2(0.5, 0.5)
	$AnimatedSprite2D.animation = "final"
	self.visible = true
	$AnimatedSprite2D.play()
	await $AnimatedSprite2D.animation_finished
	collider.disabled = false
	anim.play("red_flash")
	camera.shake(10.0, 2.0)
	await anim.animation_finished
	can_move = true

func check_state(check : States):
	return state == check

func set_state(set_to : States):
	state = set_to

func reset():
	self.visible = false
	$AnimatedSprite2D.scale = Vector2(0.5, 0.5)
	$AnimatedSprite2D.animation = "open"
	$AnimatedSprite2D.position = regular_position.position
	self.rotation = deg_to_rad(0)
	$AnimatedSprite2D.rotation = deg_to_rad(0)
	$AnimatedSprite2D.flip_v = false
	if GlobalVariables.health <= 0.0:
		await get_tree().create_timer(0.2).timeout
		finale()
	else:
		await get_tree().create_timer(0.3).timeout
		state = States.Idle


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		can_move = false
		camera.shake(20.0, 2.0)
		audio.stream = preload("res://Audio/Boom.wav")
		audio.play()
		await get_tree().create_timer(0.5).timeout
		scene_handler.win()


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Core"):
		can_move = false
		GlobalVariables.loss_win = true
		camera.shake(20.0, 2.0)
		audio.stream = preload("res://Audio/Boom.wav")
		audio.play()
		await get_tree().create_timer(0.5).timeout
		get_tree().get_first_node_in_group("Core").hit()
		scene_handler.lose()
