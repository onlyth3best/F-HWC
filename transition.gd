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
	if State.numBoxes >= 4:
		$Garage.visible = true

# - - - - - - - #
func _on_back_home_pressed() -> void:
	get_tree().change_scene_to_file("res://* SCENES/main.tscn")

func _on_level_one_pressed() -> void:
	get_tree().change_scene_to_file("res://* SCENES/level_one.tscn")

func _on_garage_pressed() -> void:
	get_tree().change_scene_to_file("res://* SCENES/garage_level.tscn")

# - - - - - - - #

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
