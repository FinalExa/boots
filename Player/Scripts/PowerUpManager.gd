class_name PowerUpManager
extends Node2D

@export var playerRef: PlayerCharacter
@export var playerMovements: PlayerMovements
@export var playerShooting: PlayerShooting
@export var playerSpeedThresholds: PlayerSpeedThresholds
@export var speedChargeBar: TextureProgressBar
@export var speedChargeLabel: Label
@export var passiveLowTimerCap: float
@export var powerUpPassiveDataBlocks: Array[PowerUpPassiveDataBlock]
var contactPowerUp: PowerUpContact
var shootPowerUp: PowerUpShoot
var speedChargePowerUp: PowerUpSpeedCharge
var trailPowerUp: PowerUpTrail
var ability1PowerUp: PowerUp
var ability2PowerUp: PowerUp
var auraPowerUp: PowerUpAura
var onPlayerPassivePowerUp: OnPlayerPassivePowerUp
var powerUpPassives: Array[PowerUp]
var lastDownIndex: int
var lastUpIndex: int

func _ready():
	if (speedChargePowerUp == null): speedChargeBar.hide()
	lastDownIndex = -1
	lastUpIndex = -1

func AssignPowerUp(powerUp: PowerUp):
	if (powerUp is PowerUpContact):
		ReplaceOldPowerUp(contactPowerUp, powerUp)
		contactPowerUp = powerUp
		return
	if (powerUp is PowerUpShoot):
		ReplaceOldPowerUp(shootPowerUp, powerUp)
		shootPowerUp = powerUp
		return
	if (powerUp is PowerUpSpeedCharge):
		ReplaceOldPowerUp(speedChargePowerUp, powerUp)
		speedChargeBar.show()
		speedChargePowerUp = powerUp
		speedChargePowerUp.speedChargeCurrentValue = 0
		speedChargePowerUp.speedChargeCurrentStacks = 0
		speedChargeBar.max_value = speedChargePowerUp.speedChargeMaxValue * 100
		return
	if (powerUp is PowerUpTrail):
		ReplaceOldPowerUp(trailPowerUp, powerUp)
		trailPowerUp = powerUp
		return
	if (powerUp is PowerUpAbility):
		if (!powerUp.secondAbilitySlot):
			ReplaceOldPowerUp(ability1PowerUp, powerUp)
			ability1PowerUp = powerUp
			return
		ReplaceOldPowerUp(ability2PowerUp, powerUp)
		ability2PowerUp = powerUp
	if (powerUp is PowerUpAura):
		ReplaceOldPowerUp(auraPowerUp, powerUp)
		auraPowerUp = powerUp
		return
	if (powerUp is OnPlayerPassivePowerUp):
		ReplaceOldPowerUp(onPlayerPassivePowerUp, powerUp)
		onPlayerPassivePowerUp = powerUp
	if (powerUp is PassivePowerUp):
		powerUpPassives.push_back(powerUp)
		AddPassiveData(powerUp)
		return

func RemovePowerUp(powerUp: PowerUp, keepBanned: bool):
	powerUp.powerUpManager = null
	if (!keepBanned): playerRef.rewardSpawn.UnbanPowerUp(powerUp)
	if (powerUp.get_parent() != playerRef.rewardSpawn): powerUp.reparent(playerRef.rewardSpawn)
	if (powerUp == contactPowerUp):
		contactPowerUp = null
		return
	if (powerUp == shootPowerUp):
		shootPowerUp = null
		return
	if (powerUp == speedChargePowerUp):
		speedChargePowerUp = null
		speedChargeBar.hide()
		return
	if (powerUp == trailPowerUp):
		trailPowerUp = null
		return
	if (powerUp == ability1PowerUp):
		ability1PowerUp = null
		return
	if (powerUp == ability2PowerUp):
		ability2PowerUp = null
		return
	if (powerUp == auraPowerUp):
		auraPowerUp = null
		return
	if (powerUp == onPlayerPassivePowerUp):
		onPlayerPassivePowerUp = null
		return
	if (powerUpPassives.has(powerUp)):
		powerUpPassives.erase(powerUp)
		RemovePassiveData(powerUp)
		return

func PlayerHasAnyBasePowerUpOfFaction(faction: PowerUp.PowerUpFaction):
	if (FactionCheck(contactPowerUp, faction) ||
	FactionCheck(shootPowerUp, faction) ||
	FactionCheck(trailPowerUp, faction) ||
	FactionCheck(speedChargePowerUp, faction) ||
	FactionCheck(ability1PowerUp, faction) ||
	FactionCheck(ability2PowerUp, faction) ||
	FactionCheck(auraPowerUp, faction) ||
	FactionCheck(onPlayerPassivePowerUp, faction)):
		return true
	return false

func FactionCheck(powerUp: PowerUp, factionToCheck: PowerUp.PowerUpFaction):
	if (powerUp != null && powerUp.powerUpFaction == factionToCheck):
		return true
	return false

func ReplaceOldPowerUp(oldPowerUp: PowerUp, newPowerUp: PowerUp):
	if (oldPowerUp != null):
		if (!newPowerUp.GetPowerUpTree().has(oldPowerUp)):
			var oldPowerUpTree: Array[PowerUp] = oldPowerUp.GetPowerUpTree()
			for i in oldPowerUpTree.size():
				if (i == 0): oldPowerUp.UnRegister(false)
				else: oldPowerUp.UnRegister(true)
		else:
			oldPowerUp.UnRegister(true)

func HitDirect(enemyController: EnemyController):
	if (contactPowerUp != null):
		contactPowerUp.HitDirect(enemyController, playerSpeedThresholds.speedIndex)

func HitClash(enemyController: EnemyController):
	if (contactPowerUp != null):
		contactPowerUp.HitClash(enemyController, playerSpeedThresholds.speedIndex)

func Ability1Used():
	if (ability1PowerUp != null):
		ability1PowerUp.ActivateAbilityPowerUp(playerSpeedThresholds.speedIndex)

func Ability2Used():
	if (ability2PowerUp != null):
		ability2PowerUp.ActivateAbilityPowerUp(playerSpeedThresholds.speedIndex)

func ShotTarget(enemyRef: EnemyController):
	if (enemyRef != null && shootPowerUp != null):
		shootPowerUp.EffectOnShotTarget(enemyRef, playerSpeedThresholds.speedIndex)

func OnPlayerPassiveActivation():
	if (onPlayerPassivePowerUp != null):
		onPlayerPassivePowerUp.OnPlayerPassiveActivated(playerSpeedThresholds.speedIndex)

func AddPassiveData(passive: PassivePowerUp):
	for i in powerUpPassiveDataBlocks.size():
		if (powerUpPassiveDataBlocks[i].powerUpFaction == passive.powerUpFaction):
			powerUpPassiveDataBlocks[i].damageBonus += passive.damageChangePercentage
			powerUpPassiveDataBlocks[i].timeBonus += passive.timeChangePercentage
			powerUpPassiveDataBlocks[i].sizeBonus += passive.sizeChangePercentage
			if (passive.specialEffectAdd != ""): powerUpPassiveDataBlocks[i].specialObjects.push_back(passive.specialEffectAdd)
		return

func RemovePassiveData(passive: PassivePowerUp):
	for i in powerUpPassiveDataBlocks.size():
		if (powerUpPassiveDataBlocks[i].powerUpFaction == passive.powerUpFaction):
			powerUpPassiveDataBlocks[i].damageBonus -= passive.damageChangePercentage
			powerUpPassiveDataBlocks[i].timeBonus -= passive.timeChangePercentage
			powerUpPassiveDataBlocks[i].sizeBonus -= passive.sizeChangePercentage
			if (passive.specialEffectAdd != ""): powerUpPassiveDataBlocks[i].specialObjects.erase(passive.specialEffectAdd)
		return
