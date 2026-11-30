class_name IceThorn
extends Area2D

var damage: float
var duration: float
var timer: float
var enemiesInRange: Array[EnemyController]
@export var activationTime: float
@export var isSuperThorn: bool
@export var thornAmount: int
@export var thornInheritPercentage: float
@export var spawnRangeValue: float
@export var spawnerRef: ObjectSpawner

func Initialize(receivedDamage: float, receivedDuration: float):
	damage = receivedDamage
	duration = receivedDuration
	timer = receivedDuration

func _process(delta):
	CheckForExplosion(delta)
	ThornTimer(delta)

func ThornTimer(delta):
	if (timer > 0):
		timer -= delta
		return
	Explode()

func CheckForExplosion(delta):
	if (activationTime > 0):
		activationTime -= delta
		return
	if (enemiesInRange.size() > 0):
		Explode()

func Explode():
	for i in enemiesInRange.size():
		enemiesInRange[i].DealTrueDamage(damage, 0, Vector2.ZERO, 0, self)
	SuperThorn()
	DeleteSelf()

func SuperThorn():
	if (isSuperThorn):
		for i in thornAmount:
			var thorn: IceThorn = spawnerRef.SpawnObject()
			thorn.global_position = self.global_position + Vector2(randf_range(-spawnRangeValue, spawnRangeValue), randf_range(-spawnRangeValue, spawnRangeValue))
			thorn.Initialize(damage * thornInheritPercentage, duration * thornInheritPercentage)

func DeleteSelf():
	self.queue_free()

func ObjectInArea(body):
	if (body is EnemyController && !enemiesInRange.has(body)):
		enemiesInRange.push_back(body)

func ObjectOutOfArea(body):
	if (body is EnemyController && enemiesInRange.has(body)):
		enemiesInRange.erase(body)
