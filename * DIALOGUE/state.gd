extends Node
# player personalities
var coolWithIt : int = 0
# relationship stats
var bobaPoints : int = 0
var caemusPoints : int = 0
var cheifPoints : int = 0


#
var numBoxes : int = 0
var numBoxesUntilNext : int = 0
var numMonsters : int = 0
#
var SpeakingDone : String = "false"
var SeenMonster : String = ""
var boxstatus : String = "none"
var playererr : CharacterBody3D = null
var seenCaemus : String = "false"
var nowHasTalked : String = "false"

var portal : Node3D = null

# functions n signalss
func go_to_scene(path: String) -> void:
	get_tree().call_deferred("change_scene_to_file", path)

signal portrait_changed(path: String)

func portrait(path: String) -> void:
	portrait_changed.emit(path)




# for the garage level
var chiefSeesYa : String = "true"
var caemusAndChief : String = "false"
