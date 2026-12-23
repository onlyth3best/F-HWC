extends Node3D

@onready var packages_text = $SubViewport/CanvasLayer/VBoxContainer/packages_delivered/text
@onready var packages_num = $SubViewport/CanvasLayer/VBoxContainer/packages_delivered/num

@onready var until_next_text = $SubViewport/CanvasLayer/VBoxContainer/until_next/text
@onready var until_next_num = $SubViewport/CanvasLayer/VBoxContainer/until_next/num

@onready var monsters_caught_text = $SubViewport/CanvasLayer/VBoxContainer/monsters_caught/text
@onready var monsters_caught_num = $SubViewport/CanvasLayer/VBoxContainer/monsters_caught/num

@onready var mystery_text = $"SubViewport/CanvasLayer/VBoxContainer/???/text"
@onready var mystery_num = $"SubViewport/CanvasLayer/VBoxContainer/???/num"
# stuff = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = idk


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
# - - - - - - - - - - - - - - - - - #
func BoxIsCollectedSoPortalDoesTheThing():
	packages_text = "packages delivered:"
	packages_num = 1
