class_name EnemyDetection
extends Area2D

var playerFound: bool
var playerRef: PlayerCharacter

@export var enemyController: EnemyController
@export var sprite: AnimatedSprite2D
@export var stopSwapSprite: bool

func _on_body_entered(body):
	SetChasePlayer(body)

func SetChasePlayer(body):
	if (!playerFound && body is PlayerCharacter):
		playerRef = body
		enemyController.playerRef = playerRef
		playerFound = true
		if (!stopSwapSprite):
			sprite.play("default")
