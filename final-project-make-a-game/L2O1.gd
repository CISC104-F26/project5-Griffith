extends Area2D
var movement_speed = 15

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = position - Vector2(1,0) * movement_speed * delta


func _on_body_entered(body: Node2D) -> void:
	get_tree().reload_current_scene()
	Input.warp_mouse(Vector2(210, 300))
