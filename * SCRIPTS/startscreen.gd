extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$background/logo/AnimationPlayer.play("glitch")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	if Input.is_action_just_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://* SCENES/main.tscn")
