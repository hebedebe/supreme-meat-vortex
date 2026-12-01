class_name BasePart
extends Node2D

@onready var lockedImage = $Locked

var locked : bool = false
var owningFrame : Frame

func _ready() -> void:
	# Ensure the variables are correctly set up
	SetLocked(locked)

func SetLocked(newLocked : bool) -> void:
	locked = newLocked
	lockedImage.visible = newLocked

func IsLocked() -> bool:
	return locked

func Destroy():
	if owningFrame:
		Destroyed()
		owningFrame.Clear()
		queue_free()

func GetAdjacentParts() -> Array[BasePart]:
	var adjacentParts : Array[BasePart]
	var adjacentFrames : Array[Frame] = [
		owningFrame.frameTop,
		owningFrame.frameTopRight,
		owningFrame.frameLeft,
		owningFrame.frameBottomRight,
		owningFrame.frameBottom,
		owningFrame.frameBottomLeft,
		owningFrame.frameRight,
		owningFrame.frameTopLeft
	]
	
	for frame in adjacentFrames:
		if frame:
			if frame.HasPart():
				adjacentParts.append(frame.containedPart)
	
	return adjacentParts
	
func GetCardinalAdjacentParts() -> Array[BasePart]:
	var adjacentParts : Array[BasePart]
	var adjacentFrames : Array[Frame] = [
		owningFrame.frameTop,
		owningFrame.frameLeft,
		owningFrame.frameBottom,
		owningFrame.frameRight
	]
	
	for frame in adjacentFrames:
		if frame:
			if frame.HasPart():
				adjacentParts.append(frame.containedPart)
	
	return adjacentParts

func GetCardinalAdjacentFrames() -> Array[Frame]:
	var adjacentFrames : Array[Frame]
	var startingAdjacentFrames : Array[Frame] = [
		owningFrame.frameTop,
		owningFrame.frameLeft,
		owningFrame.frameBottom,
		owningFrame.frameRight
	]
	
	for frame in startingAdjacentFrames:
		if frame:
			adjacentFrames.append(frame)
	
	return adjacentFrames
	
func GetDiagonalAdjacentFrames() -> Array[Frame]:
	var adjacentFrames : Array[Frame]
	var startingAdjacentFrames : Array[Frame] = [
		owningFrame.frameTopLeft,
		owningFrame.frameTopRight,
		owningFrame.frameBottomLeft,
		owningFrame.frameBottomRight
	]
	
	for frame in startingAdjacentFrames:
		if frame:
			adjacentFrames.append(frame)
	
	return adjacentFrames
	
func GetDiagonalAdjacentParts() -> Array[BasePart]:
	var adjacentParts : Array[BasePart]
	var startingAdjacentFrames : Array[Frame] = [
		owningFrame.frameTopLeft,
		owningFrame.frameTopRight,
		owningFrame.frameBottomLeft,
		owningFrame.frameBottomRight
	]
	
	for frame in startingAdjacentFrames:
		if frame:
			if frame.HasPart():
				adjacentParts.append(frame.containedPart)
	
	return adjacentParts

func AddScore(score : int):
	(get_tree().get_first_node_in_group("Game") as GameManager).AddScore(score)

#Overrideable functions
func GetDescription() -> String:
	return "Does nothing. If you're seeing this, it's a bug."

func GetName() -> String:
	return "Base Part"

func Pulse():
	pass

func EndPulse():
	pass

func Destroyed():
	pass
