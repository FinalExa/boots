class_name LightningStrike
extends EffectOverTime

@export var lightningStrikeFrequency: float
@export var lightningStrikeSprite: Sprite2D
@export var lightningStrikeVisibleDuration: float
@export var isArea: bool
var lightningStrikeVisibleTimer: float
var enemiesInArea: Array[EnemyController]

func ReadyOperations():
	lightningStrikeSprite.hide()
	intervalDuration = lightningStrikeFrequency
	intervalTimer = intervalDuration

func ProcessOperations(delta):
	LightningStrikeVisibleTimer(delta)

func ExecuteEffect(_delta):
	ref.DealTrueDamage(damage, 0, Vector2.ZERO, 0, self)
	DamageEnemies()
	lightningStrikeSprite.show()
	lightningStrikeVisibleTimer = lightningStrikeVisibleDuration

func LightningStrikeVisibleTimer(delta):
	if (lightningStrikeSprite.visible == true):
		if (lightningStrikeVisibleTimer > 0):
			lightningStrikeVisibleTimer -= delta
			return
		lightningStrikeSprite.hide()

func DamageEnemies():
	if (isArea && enemiesInArea.size() > 0):
		for i in enemiesInArea.size():
			enemiesInArea[i].DealTrueDamage(damage, 0, Vector2.ZERO, 0, self)

func ObjectInArea(body):
	if (isArea && body is EnemyController && !enemiesInArea.has(body)):
		enemiesInArea.push_back(body)

func ObjectOutOfArea(body):
	if (isArea && body is EnemyController && enemiesInArea.has(body)):
		enemiesInArea.erase(body)
