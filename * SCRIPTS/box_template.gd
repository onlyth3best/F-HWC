extends Area3D

@onready var prompt_label : Label3D = $InteractText
@onready var player : CharacterBody3D = $"../../Player"


func interact():
	print("small box pickup")
	# inventory
	InventoryHandler._add_item("SmallBox")
	#turn of physics temp
	player.set_physics_process(false)
	var ended_resource: DialogueResource = await DialogueManager.dialogue_ended
	queue_free() # TO DELETE





func show_prompt():
	prompt_label.visible = true
	
func hide_prompt():
	prompt_label.visible = false
