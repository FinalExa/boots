class_name IceFrozen
extends EffectOverTime

func ExecuteEffect(delta):
	SetStunned()

func SetStunned():
	ref.enemyStunned.SetStunned()

func OnEffectEnd():
	ref.enemyStunned.RemoveStunned()
