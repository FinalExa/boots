class_name EnemyEffects
extends Node2D

@export var enemyController: EnemyController
var directDamageEffects: Array[EffectOverTime]
var currentEffectsOverTime: Array[EffectOverTime]

func SetEffectOverTime(effect: EffectOverTime):
	for i in currentEffectsOverTime.size():
		if (currentEffectsOverTime[i].effectName == effect.effectName):
			if (effect.stackable):
				currentEffectsOverTime[i].Stack(effect)
			effect.call_deferred("DeleteSelf")
			return
	AddEffectOverTime(effect)

func AddEffectOverTime(effect: EffectOverTime):
	currentEffectsOverTime.push_back(effect)
	call_deferred("PlaceEffect", effect)
	effect.Initialize(enemyController)
	if (effect.conditionalType == EffectOverTime.ConditionalType.HEALTH):
		enemyController.enemyHealth.RegisterExtraDamageEffect(effect)
	if (effect.conditionalType == EffectOverTime.ConditionalType.DIRECT):
		directDamageEffects.push_back(effect)

func PlaceEffect(effect: EffectOverTime):
	add_child(effect)
	effect.global_position = self.global_position

func UnsetEffectOverTime(effect: EffectOverTime):
	if (currentEffectsOverTime.has(effect)):
		currentEffectsOverTime.erase(effect)
		enemyController.enemyHealth.UnregisterExtraDamageEffect(effect)
		effect.call_deferred("DeleteSelf")
		if (directDamageEffects.has(effect)): directDamageEffects.erase(effect)

func UnsetEffectsOverTime():
	if (currentEffectsOverTime.size() > 0):
		for i in currentEffectsOverTime.size():
			currentEffectsOverTime[i].call_deferred("DeleteSelf")
		currentEffectsOverTime.clear()
