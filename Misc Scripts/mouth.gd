extends Node2D

@export var frames : Array[Frame]
@export var parts : Array[PackedScene]

func _ready() -> void:
	PopulateFrames()

func PopulateFrames():
	for frame in frames:
		if frame.HasPart(): continue;
		var newPart = parts.pick_random().instantiate();
		frame.SetContainedPart(newPart)
		print("Populated frame ", frame)
