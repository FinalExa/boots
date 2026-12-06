class_name LightningStrike
extends EffectOverTime

@export var lightningStrikeFrequency: float
@export var lightningStrikeSprite: Sprite2D
@export var lightningStrikeVisibleDuration: float
var lightningStrikeVisibleTimer: float

func ReadyOperations():
	lightningStrikeSprite.hide()
	intervalDuration = lightningStrikeFrequency
	intervalTimer = intervalDuration

func ProcessOperations(delta):
	LightningStrikeVisibleTimer(delta)

func ExecuteEffect(_delta):
	ref.DealTrueDamage(damage, 0, Vector2.ZERO, 0, self)
	lightningStrikeSprite.show()
	lightningStrikeVisibleTimer = lightningStrikeVisibleDuration

func LightningStrikeVisibleTimer(delta):
	if (lightningStrikeSprite.visible == true):
		if (lightningStrikeVisibleTimer > 0):
			lightningStrikeVisibleTimer -= delta
			return
		lightningStrikeSprite.hide()
