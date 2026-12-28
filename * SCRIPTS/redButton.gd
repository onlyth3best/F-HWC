extends Area3D
@onready var prompt_label : Label3D = $InteractText
@onready var animPlayerWD : AnimationPlayer = $"../../doorwalls/AnimationPlayer_WALLDOOR"
var IsOpen = false


#
#var bovril_slep = load("res://* FILES/Art/slep.png")
"""
func _ready() -> void:
	prompt_label.visible = false
	print("label is hidden")

func _process(_delta: float) -> void:
	if State.SpeakingDone == "true":
		prompt_label.visible = true
		print("label is showing")
"""

func interact():
	if State.SpeakingDone == "true":
		print("you pressed up this button!!")
		#$"../../../bovril".texture = bovril_slep
		
		#queue_free() TO DELETE
		if !IsOpen:
			animPlayerWD.play("dooropen")
			IsOpen = true
		else:
			animPlayerWD.play("doorclose")
			IsOpen = false
		$"../../doorwalls/DoorCreak".play()
	
func show_prompt():
	if State.SpeakingDone == "true":
		prompt_label.visible = true
	
func hide_prompt():
	if State.SpeakingDone == "true":
		prompt_label.visible = false
