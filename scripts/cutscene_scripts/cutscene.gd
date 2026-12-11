extends Area2D

# Идентификатор катсцены
@export var trigger_id: StringName = &"Cutscene_1"

# Список ловушек для изменения
@export var traps: Array[Trap] = []

# Ссылка на рассказчика
@export var narrator: Node

var is_playing: bool = false

func _on_body_entered(body: Node2D) -> void:
	if body.name != "MainChar":
		return

	if is_playing:
		return

	if Global.is_trigger_activated(trigger_id):
		return

	start_cutscene(body)

# Запуск катсцены
func start_cutscene(body: CharacterBody2D) -> void:
	is_playing = true

	# Регистрация активации
	Global.activate_trigger(trigger_id)

	# Блокировка персонажа
	body.can_move = false
	body.velocity = Vector2.ZERO

	# Запуск анимации
	$AnimationPlayer.play("cutscene")

	# Изменение ловушек
	for trap in traps:
		if trap != null:
			await trap.apply_trap_change()

	# Ожидание завершения диалога
	while narrator.is_showing:
		await get_tree().process_frame

	# Возвращение управления
	body.can_move = true

	is_playing = false
