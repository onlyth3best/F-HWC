extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	#for stuff in %Destiantion.get_children():
		pass

func _on_screen_exited():
	queue_free() #idk if this actually does anything lol
