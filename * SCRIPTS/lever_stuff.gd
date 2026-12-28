extends Area3D

var flip = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if flip == 1:
		$"../garage_door".play("Door_001|Open")
		flip = 0
	else:
		$"../garage_door".play("Door_001|Close")
		flip = 1

"""
func interact():
	print("you switched this lever!!")
	# inventory
	
	queue_free() # TO DELETE
"""
