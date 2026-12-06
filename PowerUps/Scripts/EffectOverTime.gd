class_name EffectOverTime
extends Node2D

@export var effectName: String
@export var frequencyType: Frequency
@export var conditionalType: ConditionalType
@export var stackable: bool
var ref: EnemyController
var damage: float
var initialized: bool
var duration: float
var timer: float
var intervalDuration: float
var intervalTimer: float
var doneStart: bool
var source: PowerUp
var receivedSources: Array[PowerUp] 

enum Frequency
{
	CONSTANT,
	INTERVAL,
	END,
	CONDITIONAL,
	START
}

enum ConditionalType
{
	NONE,
	HEALTH,
	DIRECT
}

func _process(delta):
	EffectOverTimeTimer(delta)
	ProcessOperations(delta)

func Initialize(enemy: EnemyController):
	ref = enemy
	timer = duration
	initialized = true
	ReadyOperations()

func EffectOverTimeTimer(delta):
	if (initialized):
		if (ref != null):
			if (timer > 0):
				timer -= delta
				ExtraTimers(delta)
				if (frequencyType == Frequency.START && !doneStart):
					ExecuteEffect(delta)
					doneStart = true
					return
				if (frequencyType == Frequency.INTERVAL && intervalDuration > 0):
					if (intervalTimer > 0):
						intervalTimer -= delta
						return
					intervalTimer += intervalDuration
					ExecuteEffect(delta)
					return
				if (frequencyType == Frequency.CONSTANT):
					ExecuteEffect(delta)
					return
				return
			if (frequencyType == Frequency.END):
				ExecuteEffect(delta)
			else:
				OnEffectEnd()
		ref.enemyEffects.UnsetEffectOverTime(self)

func End():
	timer = 0
	OnEffectEnd()

func ExtraTimers(_delta):
	pass

func ReadyOperations():
	pass

func ProcessOperations(_delta):
	pass

func ExecuteEffect(_delta):
	pass

func ConditionalEffect(_value):
	pass

func OnEffectEnd():
	pass

func DeleteSelf():
	queue_free()

func Stack(effect: EffectOverTime):
	if (self.effectName == effect.effectName && self.source != effect.source && !receivedSources.has(effect.source)):
		self.damage += effect.damage
		self.timer += effect.duration
		receivedSources.push_back(effect.source)
