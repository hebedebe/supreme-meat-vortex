class_name Frame
extends Node2D

const MIN_FRAME_SIZE : float = 0.8
const MAX_FRAME_SIZE : float = 1.0

@onready var defaultSprite = $Default
@onready var hoverSprite = $Hover
@onready var button = $Button

@export var containedPart : BasePart

#Adjacent frames
@export var frameTop : Frame
@export var frameRight : Frame
@export var frameBottom : Frame
@export var frameLeft : Frame
@export var frameTopLeft : Frame
@export var frameTopRight : Frame
@export var frameBottomLeft : Frame
@export var frameBottomRight : Frame

var hovered : bool = false

func _ready() -> void:
	# slightly randomize the scale of the boxes
	defaultSprite.scale = Vector2(randf_range(MIN_FRAME_SIZE,MAX_FRAME_SIZE), 
		randf_range(MIN_FRAME_SIZE,MAX_FRAME_SIZE))
	hoverSprite.scale = Vector2(randf_range(MIN_FRAME_SIZE,MAX_FRAME_SIZE), 
		randf_range(MIN_FRAME_SIZE,MAX_FRAME_SIZE))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	defaultSprite.visible = !hovered;
	hoverSprite.visible = hovered;
	
	$HoverPrompt.visible = hovered and HasPart()
	var inspecting : bool = hovered and Input.is_action_pressed("inspect") and HasPart()
	$DescriptionContainer.visible = inspecting
	if inspecting:
		$DescriptionContainer/VBoxContainer/Name.text = containedPart.GetName()
		$DescriptionContainer/VBoxContainer/Description.text = containedPart.GetDescription()

func SetContainedPart(part : BasePart):
	if part.get_parent():
		part.reparent($Contents)
	else:
		$Contents.add_child(part)
	part.position = Vector2.ZERO
	containedPart = part
	part.owningFrame = self
	$Squelch.play()

func _on_button_mouse_entered() -> void:
	hovered = true

func _on_button_mouse_exited() -> void:
	hovered = false

func _on_button_pressed() -> void:
	if IsLocked(): return
	var gameManager = get_tree().root.get_node("Game")
	if gameManager is GameManager:
		gameManager.RegisterClick(self)

func IsLocked() -> bool:
	if containedPart:
		return containedPart.IsLocked()
	return false
	
func HasPart() -> bool:
	return containedPart != null
	
func TransferPartTo(newFrame : Frame):
	if HasPart():
		if !newFrame.HasPart():
			newFrame.SetContainedPart(containedPart)
			containedPart = null

func Clear():
	containedPart = null
