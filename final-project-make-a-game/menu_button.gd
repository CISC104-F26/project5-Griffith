extends MenuButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_popup().add_item("1")
	get_popup().add_item("2")
	get_popup().add_item("3")
	get_popup().add_item("4")
	get_popup().add_item("5")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
