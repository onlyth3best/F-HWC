extends Area3D

@onready var prompt_label : Label3D = $InteractText
@onready var player : CharacterBody3D = State.playererr


func interact():
	print("small box pickup")
	# inventory
	InventoryHandler._add_item("SmallBox")
		#turn of physics temp:
	#player.set_physics_process(false)
	queue_free() # TO DELETE
	State.numBoxes += 1





func show_prompt():
	prompt_label.visible = true
	
func hide_prompt():
	prompt_label.visible = false
