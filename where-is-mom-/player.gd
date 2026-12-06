extends CharacterBody2D

signal health_changed(value: int)  

const SWIM_SPEED := 80.0          
const MAX_HEALTH := 3             
const INVULNERABLE_TIME := 1.2    
const KNOCKBACK_SPEED := 150.0    
const DASH_SPEED := 300.0         
const DASH_TIME := 0.25           
const DASH_COOLDOWN := 0.8        
const JUMP_SPEED := 200.0        
const JUMP_TIME := 0.5            
const JUMP_COOLDOWN := 1.0        
const DOUBLE_TAP_TIME := 0.3     

@export var can_dash := false     
@export var can_jump := false     

var _guiding := false             
var health := MAX_HEALTH          
var _invulnerable := 0.0          
var _start_position := Vector2.ZERO   
var can_move := true              
var current_push := Vector2.ZERO  
var _dash_timer := 0.0            
var _jump_timer := 0.0           
var _cooldown := 0.0              
var _last_tap := -1.0            

func _ready() -> void:
	_start_position = global_position
	_update_look()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		_guiding = event.pressed
		if event.pressed:
			
			var now := Time.get_ticks_msec() / 1000.0
			if now - _last_tap < DOUBLE_TAP_TIME:
				if can_jump:
					_try_jump()      
				else:
					_try_dash()     
			_last_tap = now

func _physics_process(delta: float) -> void:
	
	if _invulnerable > 0.0:
		_invulnerable -= delta
		$Sprite.visible = int(_invulnerable * 10.0) % 2 == 0
	else:
		$Sprite.visible = true

	_cooldown = maxf(_cooldown - delta, 0.0)

	if _jump_timer > 0.0:
		
		_jump_timer -= delta
		var t := 1.0 - _jump_timer / JUMP_TIME      
		$Sprite.scale = Vector2.ONE * (1.0 + 0.6 * sin(t * PI))
		if _jump_timer <= 0.0:
			$Sprite.scale = Vector2.ONE              
	elif _dash_timer > 0.0:
		
		_dash_timer -= delta
	else:
		var wanted := Vector2.ZERO
		if _guiding and can_move:
			var to_target := get_global_mouse_position() - global_position
			if to_target.length() > 3.0:
				wanted = to_target.normalized() * SWIM_SPEED
	
		velocity = velocity.lerp(wanted + current_push, 12.0 * delta)

	if velocity.length() > 8.0:
		rotation = lerp_angle(rotation, velocity.angle(), 14.0 * delta)
	move_and_slide()


func _tap_direction() -> Vector2:
	var dir := (get_global_mouse_position() - global_position).normalized()
	if dir == Vector2.ZERO:
		dir = Vector2.RIGHT.rotated(rotation)  
	return dir

func _try_dash() -> void:
	if not can_dash or not can_move or _cooldown > 0.0:
		return
	velocity = _tap_direction() * DASH_SPEED
	_dash_timer = DASH_TIME
	_cooldown = DASH_COOLDOWN

func _try_jump() -> void:
	if not can_move or _cooldown > 0.0:
		return
	velocity = _tap_direction() * JUMP_SPEED
	_jump_timer = JUMP_TIME
	_cooldown = JUMP_COOLDOWN


func grow_legs() -> void:
	can_dash = true
	_update_look()
	print("Grew back legs! Dash unlocked")


func grow_front_legs() -> void:
	can_dash = true
	can_jump = true
	_update_look()
	print("Grew front legs! Jump unlocked")


func _update_look() -> void:
	if can_jump:
		$Sprite.play("swim_4legs")
	elif can_dash:
		$Sprite.play("swim_legs")
	else:
		$Sprite.play("swim")

func hit(from: Vector2) -> void:
	if _invulnerable > 0.0 or _jump_timer > 0.0:
		return                       
	health -= 1
	health_changed.emit(health)       
	print("Ouch! Hearts left: ", health)
	if health <= 0:
		_respawn()
		return
	_invulnerable = INVULNERABLE_TIME
	_dash_timer = 0.0               
	velocity = (global_position - from).normalized() * KNOCKBACK_SPEED

func _respawn() -> void:
	print("Out of hearts - back to start")
	global_position = _start_position
	velocity = Vector2.ZERO
	health = MAX_HEALTH
	health_changed.emit(health)      
	_invulnerable = 1.0


func heal() -> bool:
	if health >= MAX_HEALTH:
		return false
	health += 1
	health_changed.emit(health)      
	print("Heart collected! Hearts: ", health)
	return true
