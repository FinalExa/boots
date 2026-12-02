class_name OnPlayerPassivePowerUp
extends PowerUp

@export var onPlayerPassiveSpawners1: Array[ObjectSpawner]
@export var onPlayerPassiveSpawners2: Array[ObjectSpawner]
@export var onPlayerPassiveSpawners3: Array[ObjectSpawner]

func OnPlayerPassiveActivated(index: int):
	if (index == 1):
		LaunchSpawners(onPlayerPassiveSpawners1)
		return
	if (index == 2):
		LaunchSpawners(onPlayerPassiveSpawners2)
		return
	if (index == 3):
		LaunchSpawners(onPlayerPassiveSpawners3)
