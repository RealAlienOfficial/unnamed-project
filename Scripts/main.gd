extends Node3D

@onready var player: CharacterBody3D = $Player/CharacterBody3D

func _ready() -> void:
	player.Jumped.connect(func():TrackPlayersJumps(1))

var PlayerItems:Array = []

var PlayerStats = {
	"Jumps": 0
}


func TrackPlayersJumps(amount: int):
	PlayerStats["Jumps"] += amount
	print("Total jumps: ", PlayerStats["Jumps"])