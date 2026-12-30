extends VBoxContainer

@onready var slots: Array[RichTextLabel] = [
	$Slot1/Slot1Text,
	$Slot2/Slot2Text,
	$Slot3/Slot3Text,
	$Slot4/Slot4Text,
	$Slot5/Slot5Text,
	$Slot6/Slot6Text,
	$Slot7/Slot7Text
]

func _ready() -> void:
	# Listen for changes from the global InventoryHandler
	InventoryHandler.inventory_updated.connect(_update_ui)
	# Sync UI immediately when the scene loads
	_update_ui(InventoryHandler.items)

func _update_ui(current_items: Array[String]) -> void:
	for i in range(slots.size()):
		slots[i].text = current_items[i]
