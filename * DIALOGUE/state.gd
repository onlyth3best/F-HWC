extends Node

#
var numBoxes : int = 0
var numBoxesUntilNext : int = 0
var numMonsters : int = 0

var SeenMonster : String = ""
#


var portal : Node3D = null
var playererr : CharacterBody3D = null
#trying sum
func go_to_scene(path: String) -> void:
	get_tree().call_deferred("change_scene_to_file", path)
#
var SpeakingDone : String = "false"
var boxstatus : String = "none"


# ---hmm trying something w portrits

signal portrait_changed(path: String)

func portrait(path: String) -> void:
	portrait_changed.emit(path)
