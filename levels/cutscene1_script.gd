extends Area2D

# Идентификатор катсцены
var trigger_id1: StringName = &"Cutscene_11"
var trigger_id2: StringName = &"Cutscene_12"
var trigger_id3: StringName = &"Cutscene_13"

# Идентификатор ловушки для проверки
var required_trap_id: int = 1

# Ловушка
@export var target_trap: Trap
@export var tutorial_walk: TileMapLayer

# Интерфейс рассказчика
@export var narrator: Node

# Определение количества смертей
var death_count: int = Global.get_trap_death_count(required_trap_id)

@onready var narrator_hand: Sprite2D = $"../../NarratorHand"
@onready var cold_lava: TileMapLayer = $"../../ColdLava1"

# Проигрыватель анимаций
@onready var animation_player: AnimationPlayer = $Cutscene1


# Восстановление состояния катсцены
func _ready() -> void:
	if Global.is_trigger_activated(trigger_id2):
		if is_instance_valid(target_trap):
			tutorial_walk.position = Vector2(-250, 0)
	if Global.is_trigger_activated(trigger_id3):
		if is_instance_valid(target_trap):
			target_trap.remove_all_traps()
			cold_lava.position = Vector2(-480.0, -192.0)

# Проверка входа персонажа
func _on_body_entered(body: Node2D) -> void:
	if body.name != "MainChar":
		return

	# Проверка количества смертей
	match death_count:
		3:
			if Global.is_trigger_activated(trigger_id1):
				return

			await start_cutscene1(body)
		5:
			if Global.is_trigger_activated(trigger_id2):
				return

			await start_cutscene2(body)
		8:
			if Global.is_trigger_activated(trigger_id3):
				return

			await start_cutscene3(body)

# Запуск катсцены 1
func start_cutscene1(body: Node2D) -> void:
	# Регистрация активации
	Global.activate_trigger(trigger_id1)

	# Запоминание состояния управления
	var previous_can_move: bool = body.get("can_move")

	# Блокировка персонажа
	body.set("can_move", false)

	if body is CharacterBody2D:
		body.velocity = Vector2.ZERO

	# Первая часть монолога
	await narrator.show_messages([
		"............?",
		"Может тебе нужна помощь?",
		"Думаю это не сильно помешает тебе играть, если я скажу, что ты можешь двигаться в другую сторону на 'D' и на стрелку 'Вправо'",
	])
	# Возвращение управления
	body.set("can_move", previous_can_move)

# Запуск катсцены 2
func start_cutscene2(body: Node2D) -> void:
	# Регистрация активации
	Global.activate_trigger(trigger_id2)

	# Запоминание состояния управления
	var previous_can_move: bool = body.get("can_move")

	# Блокировка персонажа
	body.set("can_move", false)

	if body is CharacterBody2D:
		body.velocity = Vector2.ZERO

	# Первая часть монолога
	await narrator.show_messages([
		"...",
		"Ладно, думаю более понятное объяснение здесь лишним не будет..."
	])

	# Запуск анимации
	if is_instance_valid(target_trap):
		animation_player.play("tutorial")
		await animation_player.animation_finished

	# Продолжение монолога
	await narrator.show_messages([
		"Надеюсь здесь наглядно видно что нужно делать."
	])

	# Возвращение управления
	body.set("can_move", previous_can_move)

# Запуск катсцены 3
func start_cutscene3(body: Node2D) -> void:
	# Регистрация активации
	Global.activate_trigger(trigger_id3)

	# Запоминание состояния управления
	var previous_can_move: bool = body.get("can_move")

	# Блокировка персонажа
	body.set("can_move", false)

	if body is CharacterBody2D:
		body.velocity = Vector2.ZERO

	# Первая часть монолога
	await narrator.show_messages([
		"..."
	])

	# Запуск анимации
	if is_instance_valid(target_trap):
		animation_player.play("minecraft")
		await animation_player.animation_finished

		# Удаление ловушки
		target_trap.remove_all_traps()


	# Возвращение управления
	body.set("can_move", previous_can_move)
