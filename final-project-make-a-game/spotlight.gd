extends PointLight2D

var has_light = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enabled = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if has_light:
		global_position = get_global_mouse_position()
		if Input.is_action_pressed("phase"):
			enabled = true
		else:
			enabled = false
	


func _on_area_2d_body_entered(body: Node2D) -> void:
	has_light = true
	enabled = false
	
