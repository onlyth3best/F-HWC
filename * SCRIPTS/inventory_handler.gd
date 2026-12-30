extends Node
signal inventory_updated(items: Array[String])
"""
@onready var S1: RichTextLabel = $Slot1/Slot1Text
@onready var S2: RichTextLabel = $Slot2/Slot2Text
@onready var S3: RichTextLabel = $Slot3/Slot3Text
@onready var S4: RichTextLabel = $Slot4/Slot4Text
@onready var S5: RichTextLabel = $Slot5/Slot5Text
@onready var S6: RichTextLabel = $Slot6/Slot6Text
@onready var S7: RichTextLabel = $Slot7/Slot7Text

var freeslots: Array[RichTextLabel] = []
var occupiedslots: Array[RichTextLabel] = []
"""

const maxSlots : int = 7
var items: Array[String] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	items.resize(maxSlots)
	items.fill("")


func _add_item(item_name: String):
	var empty_index: int = items.find("")
	if empty_index == -1:
		print("full inv.")
		return false
	items[empty_index] = item_name
	inventory_updated.emit(items)
	return true
	
func _remove_item(slot_index: int):
	if slot_index >= 0 and slot_index < maxSlots:
		items[slot_index] = ""
		inventory_updated.emit(items)

func _remove_item_by_name(item_name: String) -> void:
	var index: int = items.find(item_name)
	if index != -1:
		_remove_item(index)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
