extends CharacterBody2D

@export var walk_speed = 200
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@export var gravity = 200.0
@export var jump_speed = -300

@onready var stand_sprite = $STAND
@onready var walk_sprite = $WALK
@onready var jump_sprite = $JUMP
@onready var crouch_sprite = $CROUCH

func _ready() -> void:
	pass
	
func _process(delta: float) -> void:
	pass
	
func hide_all():
	stand_sprite.visible = false
	walk_sprite.visible = false
	jump_sprite.visible = false
	crouch_sprite.visible = false

func _physics_process(delta: float) -> void:
	hide_all()
	velocity.y += delta * gravity
	
	if is_on_floor():
		stand_sprite.visible = true
		
	if is_on_floor()==false:
		jump_sprite.visible = true
	
	#infinite jumps
	if is_on_floor()==false and Input.is_action_just_pressed('ui_up'):
		velocity.y = jump_speed
		
	#if is_on_floor()==false and Input.is_action_just_pressed('ui_up'):
		#velocity.y -+ delta*gravity
		
	#fastfall
	if is_on_floor()==false and Input.is_action_just_pressed('ui_down'):
		velocity.y = -jump_speed*2

	if is_on_floor() and Input.is_action_just_pressed('ui_up'):
		velocity.y = jump_speed
	#crouching
	if is_on_floor() and Input.is_action_pressed('ui_down'):
		stand_sprite.visible=false
		crouch_sprite.visible=true
		
			
			

	if Input.is_action_pressed("ui_left"):
		#switch facing direction
		velocity.x = -walk_speed
		stand_sprite.visible=false
		walk_sprite.visible=true
		walk_sprite.flip_h=true
		crouch_sprite.flip_h = true
		jump_sprite.flip_h = true
		stand_sprite.flip_h = true
		if is_on_floor()==false:
			walk_sprite.visible=false
		#crawl
		if is_on_floor() and Input.is_action_pressed('ui_down'):
			stand_sprite.visible=false
			walk_sprite.visible=false
			velocity.x = -walk_speed*0.25
	elif Input.is_action_pressed("ui_right"):
		velocity.x =  walk_speed
		stand_sprite.visible=false
		walk_sprite.visible=true
		walk_sprite.flip_h= false
		crouch_sprite.flip_h = false
		jump_sprite.flip_h = false
		stand_sprite.flip_h = false
		if is_on_floor()==false:
			walk_sprite.visible=false
		if is_on_floor() and Input.is_action_pressed('ui_down'):
			stand_sprite.visible=false
			walk_sprite.visible=false
			velocity.x =  walk_speed*0.25
	else:
		velocity.x = 0

	# "move_and_slide" already takes delta time into account.
	move_and_slide()
