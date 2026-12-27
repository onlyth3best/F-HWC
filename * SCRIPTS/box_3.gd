extends Area3D

@onready var prompt_label : Label3D = $InteractText
@onready var player : CharacterBody3D = $"../../Player"



var testt: DialogueResource = load("res://* DIALOGUE/boba_testik.dialogue")

func interact():
	print("you picked up this box!!")
	# inventory
	InventoryHandler._add_item("A Mysterious Box")
	#turn of physics temp
	player.set_physics_process(false)
	DialogueManager.show_dialogue_balloon(testt, "take_box")
	var ended_resource: DialogueResource = await DialogueManager.dialogue_ended
	if ended_resource == testt:
		# Trigger your scene change, unlock movement, spawn an item, etc.
		print("dialogue has ended")
		# let em move again
		$"../../Player".set_physics_process(true)
		State.numBoxes += 1
	queue_free() # TO DELETE





func show_prompt():
	prompt_label.visible = true
	
func hide_prompt():
	prompt_label.visible = false

# inventar (aka the freakishly bad inventory system)
	#@export var item_name: String = "weird box"
	#@onready var icon = preload("res://* FILES/Art/eyehover.png")
	#@export var is_stackable: bool = false
# - - - - - - - - - - - - - - - - - # - - - - - - - - - - - - - - - - - #
#@export var dialogue_resource: DialogueResource
#@export var start_title: String = "start"

"""
func action() -> void:
	# ------- physics ------- #
	$"../../Player".set_physics_process(false)
	# ------- physics end ------- #
	
	var balloon: Node = Balloon.instantiate()
	get_tree().current_scene.add_child(balloon)
	balloon.start(dialogue_resource, dialogue_start)
	
	# ------- physics ------- #
	var ended_resource: DialogueResource = await DialogueManager.dialogue_ended
	if ended_resource == dialogue_resource:
		$"../../Player".set_physics_process(true)
	# ------- physics end ------- #
"""
