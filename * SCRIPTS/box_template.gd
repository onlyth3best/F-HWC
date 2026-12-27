extends Area3D

@onready var prompt_label : Label3D = $InteractText
@onready var player : CharacterBody3D = State.playererr


func interact():
	print("small box pickup")
	# inventory
	InventoryHandler._add_item("SmallBox")
	#turn of physics temp
	player.set_physics_process(false)
	queue_free() # TO DELETE
	State.numBoxes += 1





func show_prompt():
	prompt_label.visible = true
	
func hide_prompt():
	prompt_label.visible = false

"""
~ start
PortalSystem: HELLO, PLAYER. HOW CAN I HELP?
- '#' OF BOXES COLLECTED?
	PortalSystem: YOU HAVE COLLECTED State.Numboxes BOXES.
	=> start
- '#' OF BOXES UNTIL NEXT LEVEL?
	PortalSystem: YOU HAVE State.NumBoxesUntilNext BOXES UNTIL THE NEXT LEVEL.
	=> start
if State.SeenMonster == "has":
	- MONSTERS VANQUISHED?
		PortalSystem: YOU HAVE VANQUISHED State.numMonsters FOES.
		=> start
- NOTHING MORE.
PortalSystem: THANK YOU FOR COMING, PLAYER.
=> END
"""
