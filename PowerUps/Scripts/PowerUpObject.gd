class_name PowerUpObject
extends Node2D

@export var powerUpFaction: PowerUp.PowerUpFaction
@export var hasEffect: bool
@export var effect: String
@export var effectDamage: float
@export var effectDuration: float
@export var hasAttachable: bool
@export var attachable: String
@export var hasSpecialObject: bool
@export var specialObject: String
@export var trueDamageCheck: bool
@export var spin: bool
@export var spinSpeed: float
var powerUpRef: PowerUp
var ref: Node2D
var level: int

func _ready():
	ReadyOperations()

func _process(delta):
	Spin(delta)
	ProcessOperations(delta)

func ReadyOperations():
	pass

func ProcessOperations(_delta):
	pass

func ApplyPowerUps(powerUpManager: PowerUpManager, id: int):
	IncreaseStats(powerUpManager.powerUpPassiveDataBlocks[id])
	if (hasSpecialObject): call_deferred("SpawnSpecialObject", specialObject)

func SetRef(externalRef):
	ref = externalRef

func IncreaseStats(_dataBlock: PowerUpPassiveDataBlock):
	pass

func SpawnSpecialObjects(specialObjects: Array[String]):
	if (specialObjects.size() > 0):
		for i in specialObjects.size():
			call_deferred("SpawnSpecialObject", specialObjects[i])

func SpawnSpecialObject(specialObj: String):
	var obj = SpawnObject(specialObj)
	self.add_child(obj)
	obj.global_position = self.global_position

func SpawnEffectOverTime(damage: float, duration: float):
	var effectRef: EffectOverTime = SpawnObject(effect)
	effectRef.damage = damage
	effectRef.duration = duration
	effectRef.source = powerUpRef
	return effectRef

func SpawnAttachable(enemyToAttach: EnemyController):
	if (hasAttachable && enemyToAttach.attachedObjects.get_child_count() == 0):
		var spawnedAttachable = SpawnObject(attachable)
		enemyToAttach.add_child(spawnedAttachable)
		spawnedAttachable.global_position = enemyToAttach.global_position
		powerUpRef.InitializePowerUpObject(spawnedAttachable)

func SpawnObject(objToSpawn: String):
	var obj_scene = load(objToSpawn)
	var obj = obj_scene.instantiate()
	return obj

func DeleteSelf():
	queue_free()

func Finalize():
	pass

func AlternativeOutcome():
	pass

func Spin(delta):
	if (spin):
		self.rotation_degrees += spinSpeed * delta
