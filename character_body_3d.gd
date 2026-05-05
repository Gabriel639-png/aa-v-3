extends CharacterBody3D

@export var speed := 5.0
@export var sensibilidade := 0.003

@onready var camera = $camera

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _physics_process(delta):
	var input_dir = Vector3.ZERO

	if Input.is_key_pressed(KEY_S):
		input_dir.x += 1 
	if Input.is_key_pressed(KEY_W):
		input_dir.x -= 1 

	input_dir = input_dir.normalized()

	velocity.x = input_dir.x * speed
	velocity.y = 0

	move_and_slide()

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		# gira o player (esquerda/direita)
		rotation.y -= event.relative.x * sensibilidade
		
		# gira a câmera (cima/baixo)
		camera.rotation.x -= event.relative.y * sensibilidade
		
		# trava o limite da câmera (pra não virar o pescoço 360°)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-60), deg_to_rad(60))
