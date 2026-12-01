class_name Board
extends Node2D

func GetContainedFrames() -> Array[Frame]:
	var containedFrames : Array[Frame];
	for child in get_children():
		if child is Frame:
			containedFrames.append(child)
	return containedFrames
