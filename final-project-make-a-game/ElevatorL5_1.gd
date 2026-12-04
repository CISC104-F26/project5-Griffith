extends Area2D
var movement_speed = 50
var going_up = false
var going_down = false
var max_height = 390.0
var min_height = 618.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if going_up:
		%Elevator.position = %Elevator.position + Vector2(0,-1) * movement_speed * delta
		if %Elevator.position.y < max_height:
			movement_speed = 0
		else:
			movement_speed = 50
		
	if going_down:
		%Elevator.position = %Elevator.position + Vector2(0,1) * movement_speed * delta
		if %Elevator.position.y > min_height: 
			movement_speed = 0
			going_down = false
			%Elevator.position.y = min_height
		else:
			movement_speed = 50
		
	
	
	
func _on_body_entered(body: Node2D) -> void:
	going_up = true



func _on_body_exited(body: Node2D) -> void:
	going_up = false
	going_down = true
