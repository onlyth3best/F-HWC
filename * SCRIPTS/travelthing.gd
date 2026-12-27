extends Node3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_area_3d_body_entered(_body: CharacterBody3D) -> void:
	#get_tree().change_scene_to_file("res://* SCENES/transition.tscn")
	pass
