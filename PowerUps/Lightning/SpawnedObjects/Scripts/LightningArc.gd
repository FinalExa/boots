class_name LightningArc
extends EffectOverTime

@export var arcSpawner: ObjectSpawner
@export var baseArcs: int
var enemiesInRange: Array[EnemyController]
var arcCount: int

func ExecuteEffect(_delta):
	for i in enemiesInRange.size():
		if (arcCount > 0):
			enemiesInRange[i].DealTrueDamage(damage, 0, Vector2.ZERO, 0, self)
			SpawnArc(enemiesInRange[i])
			arcCount -= 1
			continue
		break

func SetArcCount(count: int):
	arcCount = count + baseArcs

func SpawnArc(enemy: EnemyController):
	var arc: ArcInstance = arcSpawner.SpawnObject()
	arc.SetPoints(ref, enemy)

func OrderByDistance():
	for y in enemiesInRange.size():
		for i in enemiesInRange.size() - y:
			if (i < enemiesInRange.size() - 1 - y):
				if (ref.global_position.distance_to(enemiesInRange[i].global_position) > ref.global_position.distance_to(enemiesInRange[i+1].global_position)):
					var tempHolder: EnemyController = enemiesInRange[i+1]
					enemiesInRange[i+1] = enemiesInRange[i]
					enemiesInRange[i] = tempHolder

func EnemyIn(body):
	if (body is EnemyController && body != ref && !enemiesInRange.has(body)):
		enemiesInRange.push_back(body)
		OrderByDistance()

func EnemyOut(body):
	if (body is EnemyController && enemiesInRange.has(body)):
		enemiesInRange.erase(body)
