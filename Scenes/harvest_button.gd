extends Button
var FIELD_ID : int = -1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Field id %d" % FIELD_ID)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _pressed() -> void:
	print("pressed harvest button")
	emit_signal("harvest_field", FIELD_ID )
