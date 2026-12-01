class_name GameManager
extends Node2D

const EULER = 2.71828

signal QuotaUpdated(newQuota)
signal ScoreUpdated(newScore)
signal RoundUpdated(newRound)

@onready var mouseLine : Line2D = $MouseLine

var selectionOne : Frame
var selectionTwo : Frame

var score : int = 0
var quota : int = 0
var round : int = 0

func _ready() -> void:
	round = 0
	IncrementRound()

func _process(_delta: float) -> void:
	UpdateLine()	

func RegisterClick(object):
	if !selectionOne:
		selectionOne = object
	elif !selectionTwo:
		selectionTwo = object
	UpdateLine()
	if selectionTwo:
		SelectionsComplete()

func UpdateLine():
	mouseLine.clear_points()
	if selectionOne:
		mouseLine.add_point(selectionOne.global_position)
		if selectionTwo:
			mouseLine.add_point(selectionTwo.global_position)
		else:
			mouseLine.add_point(get_global_mouse_position())

func DeregisterSelections():
	selectionOne = null
	selectionTwo = null

func SelectionsComplete():
	print("Selection complete")
	if selectionOne.HasPart():
		if selectionTwo.HasPart():
			var partOne = selectionOne.containedPart
			var partTwo = selectionTwo.containedPart
			selectionOne.SetContainedPart(partTwo)
			selectionTwo.SetContainedPart(partOne)
			print("invalid selection two (has part)")
		else:
			selectionOne.TransferPartTo(selectionTwo)
	else:
		print("invalid selection 1 (no part)")
	DeregisterSelections()

func Pulse():
	var board = (get_node("Board") as Board)
	var frames = board.GetContainedFrames()
	# Lock all parts
	for frame in frames:
		if frame.HasPart():
			frame.containedPart.SetLocked(true)
	
	#pulse all parts
	for frame in frames:
		if frame.HasPart():
			frame.containedPart.Pulse()
		
	# trigger all end pulse moves
	for frame in frames:
		if frame.HasPart():
			frame.containedPart.EndPulse()
			
	
	if (score < quota):
		print("Round failed.")
		get_tree().change_scene_to_file("res://Scenes/game_over.tscn")
		return
			
	IncrementRound()
	
	#ResetScore()
	
	$Mouth.PopulateFrames()
	
func AddScore(scoreToAdd: int):
	score += scoreToAdd
	print("Added score ", scoreToAdd)
	ScoreUpdated.emit(score)

func ResetScore():
	AddScore(-score)

func CalculateQuota() -> int:
	#quota = (1/(1+EULER**(-round+4)))*3000 + score
	#if round > 8:
		#quota += (round-8)*100
	quota = round*10 + (score-round)*0.9;
	QuotaUpdated.emit(quota)
	return quota
	
func IncrementRound():
	round+=1
	RoundUpdated.emit(round)
	CalculateQuota()
