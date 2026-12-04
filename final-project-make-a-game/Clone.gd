extends CharacterBody2D

var cloned = false
var connected = false
func _ready() -> void:
	set_collision_layer(0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	if connected: 
		position = get_node("../WASD").position
	
	if not cloned:
		connected = true
		set_collision_layer(0)
	
	if cloned:
		set_collision_layer(1)
		#position += Vector2(30,0)
		connected = false
		
		
	if Input.is_action_just_pressed("clone"):
		cloned = true
		
	if Input.is_action_just_pressed("return"):
		$"../WASD".global_position = position
		cloned = false
	
