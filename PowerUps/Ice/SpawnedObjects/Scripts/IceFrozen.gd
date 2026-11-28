class_name IceFrozen
extends EffectOverTime

func ExecuteEffect(_delta):
	SetStunned()

func SetStunned():
	ref.enemyStunned.SetStunned()

func OnEffectEnd():
	ref.enemyStunned.RemoveStunned()

func ConditionalEffect(value):
	End()
	return value + damage
