extends Area3D

@onready var prompt_label : Label3D = $InteractText
@onready var GarageCollision: CollisionShape3D = $"../garage_door/RigidBody3D/CollisionShape3D"

var flip = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func interact():
	$garage_creak.play()
	if flip == 1:
		$"../garage_door/AnimationPlayer".play("Door_001|Open")
		flip = 0
		$levermode2.visible = true
		$levermode1.visible = false
		GarageCollision.disabled = true
	elif flip == 0:
		$"../garage_door/AnimationPlayer".play("Door_001|Close")
		flip = 1
		$levermode2.visible = false
		$levermode1.visible = true
		GarageCollision.disabled = false


"""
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



"""

func show_prompt():
	prompt_label.visible = true
	
func hide_prompt():
	prompt_label.visible = false
