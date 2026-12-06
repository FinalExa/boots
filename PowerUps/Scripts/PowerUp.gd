class_name PowerUp
extends Node2D

enum PowerUpFaction {
	BOMB,
	FIRE,
	ICE,
	LIGHTNING
}

@export var powerUpName: String
@export var powerUpDescription: String
@export var powerUpFaction: PowerUpFaction

@export var previousPowerUp: PowerUp
@export var nextPowerUp: PowerUp

var playerRef: PlayerCharacter
var powerUpManager: PowerUpManager
var passiveDataID: int
var parent: Node2D

func _ready():
	parent = self.get_parent()
	ReadyOperations()

func ReadyOperations():
	pass

func Register(player: PlayerCharacter):
	playerRef = player
	self.reparent(playerRef.powerUpManager)
	self.global_position = playerRef.powerUpManager.global_position
	self.global_rotation = playerRef.powerUpManager.global_rotation
	self.powerUpManager = playerRef.powerUpManager
	powerUpManager.AssignPowerUp(self)
	for i in powerUpManager.powerUpPassiveDataBlocks.size():
		if (powerUpManager.powerUpPassiveDataBlocks[i].powerUpFaction == powerUpFaction):
			passiveDataID = i
			break

func UnRegister(keepBanned: bool):
	powerUpManager.RemovePowerUp(self, keepBanned)
	playerRef = null

func GetPowerUpTree():
	var powerUps: Array[PowerUp] = []
	powerUps.push_front(self)
	var powerUp: PowerUp = self
	while (powerUp.previousPowerUp != null):
		powerUp = previousPowerUp
		powerUps.push_front(powerUp)
	return powerUps

func InitializePowerUpObject(powerUpObject: PowerUpObject):
	powerUpObject.powerUpRef = self
	powerUpObject.ApplyPowerUps(powerUpManager, passiveDataID)
	powerUpObject.Finalize()
	powerUpObject.level = playerRef.playerSpeedThresholds.speedIndex
	return powerUpObject

func LaunchSpawners(spawners: Array[ObjectSpawner]):
	for i in spawners.size():
		CreatePowerUpEffect(spawners[i])

func LaunchSpawnersWithRef(spawners: Array[ObjectSpawner], ref):
	for i in spawners.size():
		CreatePowerUpEffectWithRef(spawners[i], ref)

func CreatePowerUpEffect(spawner: ObjectSpawner):
	var spawnedPowerUpObject: PowerUpObject = spawner.SpawnObject()
	if (spawnedPowerUpObject != null):
		return InitializePowerUpObject(spawnedPowerUpObject)

func CreatePowerUpEffectWithRef(spawner: ObjectSpawner, ref):
	var spawnedPowerUpObject: PowerUpObject = spawner.SpawnObject()
	if (spawnedPowerUpObject != null):
		InitializePowerUpObject(spawnedPowerUpObject)
		spawnedPowerUpObject.SetRef(ref)
